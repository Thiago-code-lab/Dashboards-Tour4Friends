import { z } from 'zod';
import rawSource from './capacity-source.json';
import type { Dataset } from '../../types/domain';
import { dateLabel } from '../format';
import { partnerServes } from '../relational/scope';

const sourceSchema = z.object({ source: z.string(), sha256: z.string().length(64),
  referenceDate: z.string().nullable(), records: z.array(z.object({
    id: z.string(), sheet: z.string(), sourceRow: z.number().int().positive(),
    order: z.number().int().positive(), city: z.string(), country: z.string(), stage: z.string(),
    score: z.number().int().min(1).max(5), classification: z.string(), bedsEstimate: z.string(), note: z.string(),
  })) });
export const capacitySource = sourceSchema.parse(rawSource);
export type StructuralCapacity = (typeof capacitySource.records)[number];
export type HotelCategory = 'Premium' | 'Conforto' | 'Economica';
export const hotelCategories: readonly HotelCategory[] = ['Premium', 'Conforto', 'Economica'];
export const CAPACITY_POLICY = { immediateOccupancy: 80, criticalOccupancy: 85,
  leadDays: [0, 180, 90, 60, 45, 30] } as const;
const sheetByRoute: Readonly<Record<string, string>> = {
  'ROT-001': 'Caminho Francês', 'ROT-002': 'Caminho Francês', 'ROT-003': 'Caminho Francês',
  'ROT-004': 'Português Central', 'ROT-005': 'Português Central',
  'ROT-006': 'Português da Costa', 'ROT-007': 'Português Central',
};
const normalize = (text: string): string => text.normalize('NFD').replace(/\p{M}/gu, '')
  .replace(/\([^)]*\)/g, '').replace(/[^\p{L}\p{N}]/gu, '').toLowerCase();
const structuralIndex = new Map(capacitySource.records.map((row) =>
  [`${row.sheet}:${normalize(row.city)}:${normalize(row.country)}`, row]));
export function structuralCapacity(routeId: string, city: string, country: string) {
  return structuralIndex.get(`${sheetByRoute[routeId]}:${normalize(city)}:${normalize(country)}`) ?? null;
}

export const hotelQuerySchema = z.object({ routeId: z.string().min(1), startDate: z.iso.date()
  .refine((value) => value >= '2026-01-01' && value <= '2030-12-31', 'Consulte uma data entre 2026 e 2030.'),
  travelers: z.number().int().min(1).max(100), rooms: z.number().int().min(1).max(100),
  roomType: z.enum(['Individual', 'Duplo casal', 'Duplo twin', 'Misto']),
  category: z.enum(['Premium', 'Conforto', 'Economica']),
}).superRefine((query, context) => {
  if (query.rooms > query.travelers || query.travelers > query.rooms * 2 ||
      (query.roomType === 'Individual' && query.rooms !== query.travelers))
    context.addIssue({ code: 'custom', message: 'Informe quartos suficientes: até duas pessoas por quarto, ou uma em individual.' });
});
export type HotelQuery = z.infer<typeof hotelQuerySchema>;
type Partner = Dataset['partners'][number];
type Commitment = { travelers: number; rooms: number | null };
export type HotelCandidate = { partner: Partner; current: Commitment; projectedRooms: number | null;
  availableRooms: number | null; projectedOccupancy: number | null; status: string };
export type StayPlan = { id: string; day: number; stage: number; city: string; country: string;
  stageLabel: string;
  date: string; structural: StructuralCapacity | null; candidates: HotelCandidate[];
  fallback: boolean; action: string; priority: number };

export function addDays(value: string, days: number): string {
  const result = new Date(`${value}T12:00:00Z`);
  result.setUTCDate(result.getUTCDate() + days);
  return result.toISOString().slice(0, 10);
}
const physicalId = (partner: Partner): string => partner.sourceId ?? partner.id;
const commitmentsCache = new WeakMap<Dataset, Map<string, Commitment>>();

/** Index all routes together: a shared hotel/date has one physical inventory. */
export function hotelCommitments(data: Dataset): Map<string, Commitment> {
  const cached = commitmentsCache.get(data);
  if (cached) return cached;
  const partners = new Map(data.partners.map((partner) => [partner.id, partner]));
  const bookings = Map.groupBy(data.bookings.filter((booking) => booking.status === 'confirmed'), (booking) => booking.departureId);
  const slotsByDepartureDate = Map.groupBy(data.allocations, (slot) => `${slot.departureId}:${slot.date}`);
  const commitments = new Map<string, Commitment>();
  for (const slot of data.allocations) {
    const partner = partners.get(slot.partnerId);
    if (!partner) continue;
    const group = bookings.get(slot.departureId) ?? [];
    const travelers = group.reduce((total, row) => total + row.travelerIds.length, 0);
    const split = (slotsByDepartureDate.get(`${slot.departureId}:${slot.date}`)?.length ?? 0) > 1;
    const rooms = split || group.some((row) => row.roomCount === undefined) ? null :
      group.reduce((total, row) => total + row.roomCount!, 0);
    const key = `${physicalId(partner)}:${slot.date}`;
    const previous = commitments.get(key) ?? { travelers: 0, rooms: 0 };
    commitments.set(key, { travelers: previous.travelers + (split ? Math.min(slot.capacity, travelers) : travelers),
      rooms: rooms === null || previous.rooms === null ? null : previous.rooms + rooms });
  }
  commitmentsCache.set(data, commitments);
  return commitments;
}

export function roomStatus(projected: number | null, total: number | undefined, current: number | null): string {
  if (projected === null || !total) return 'Quartos a confirmar';
  if (projected > total) return 'Superlotação projetada';
  if (projected === total) return 'Lotado após esta consulta';
  if (projected / total * 100 >= CAPACITY_POLICY.immediateOccupancy) return 'Alta ocupação projetada';
  return current === 0 ? 'Livre na base T4F' : 'Boa capacidade na base T4F';
}

function candidate(partner: Partner, query: HotelQuery, commitments: Map<string, Commitment>, date: string): HotelCandidate {
  const current = commitments.get(`${physicalId(partner)}:${date}`) ?? { travelers: 0, rooms: 0 };
  const projectedRooms = current.rooms === null ? null : current.rooms + query.rooms;
  return { partner, current, projectedRooms,
    availableRooms: current.rooms === null || partner.rooms === undefined ? null : Math.max(0, partner.rooms - current.rooms),
    projectedOccupancy: projectedRooms === null || !partner.rooms ? null : projectedRooms / partner.rooms * 100,
    status: roomStatus(projectedRooms, partner.rooms, current.rooms) };
}

function reserveAction(score: number | undefined, occupancy: number | null): string {
  if (score === 1 || (occupancy ?? 0) >= CAPACITY_POLICY.immediateOccupancy) return 'Reservar imediatamente (gargalo crítico)';
  if (score === 2) return 'Antecipar bloqueio (+90 dias)';
  return score === undefined ? 'Confirmar capacidade e disponibilidade' : 'Fluxo normal · confirmar disponibilidade';
}

export function planHotelStays(data: Dataset, input: HotelQuery): StayPlan[] {
  const query = hotelQuerySchema.parse(input);
  if (!data.routes.some((route) => route.id === query.routeId)) throw new Error('Roteiro não cadastrado.');
  const commitments = hotelCommitments(data);
  const premiumCities = new Set(data.partners.filter((partner) => partner.hotelCategory === 'Premium').map((partner) => partner.locality));
  const partnersByCity = Map.groupBy(data.partners.filter((partner) => partnerServes(partner, query.routeId)), (partner) => partner.cityId ?? partner.locality);
  let walkingStage = 0;
  return (data.routeNights ?? []).filter((stay) => stay.routeId === query.routeId).sort((a, b) => a.order - b.order).flatMap((stay) => {
    const stageLabel = stay.kind === 'caminhada' ? `Etapa ${++walkingStage}` : stay.kind === 'pre-etapa' ? 'Pré-etapa' : 'Pós-etapa';
    const partners = partnersByCity.get(stay.cityId) ?? partnersByCity.get(stay.city) ?? [];
    const exact = partners.filter((partner) => partner.hotelCategory === query.category);
    const fallback = query.category === 'Premium' && !exact.length &&
      !premiumCities.has(stay.city);
    const eligible = fallback ? partners.filter((partner) => partner.hotelCategory === 'Conforto') : exact;
    const structural = structuralCapacity(query.routeId, stay.city, stay.country);
    return Array.from({ length: stay.nights }, (_, night): StayPlan => {
      const day = stay.day + night, date = addDays(query.startDate, day - 1);
      const candidates = eligible.map((partner) => candidate(partner, query, commitments, date))
        .sort((a, b) => (a.projectedOccupancy ?? Infinity) - (b.projectedOccupancy ?? Infinity) || a.partner.id.localeCompare(b.partner.id));
      const pressure = candidates[0]?.projectedOccupancy ?? null;
      const score = structural?.score;
      const priority = score === 1 ? 0 : (pressure ?? 0) >= 80 ? 1 : score === 2 ? 2 : !candidates.length ? 3 : 4;
      return { id: `${stay.id}:${night}`, day, stage: stay.order, stageLabel, city: stay.city, country: stay.country,
        date, structural, candidates, fallback, action: reserveAction(score, pressure),
        priority: priority * 1000 + (score ?? 6) * 100 - Math.min(pressure ?? 0, 99) };
    });
  });
}

export function blockingRecommendation(plans: StayPlan[], startDate: string) {
  const scores = plans.flatMap((row) => row.structural ? [row.structural.score] : []);
  if (!scores.length) return null;
  const worst = Math.min(...scores);
  const days = CAPACITY_POLICY.leadDays[worst]!;
  return { days, deadline: addDays(startDate, -days), worst };
}

export function contactRequest(plans: StayPlan[], query: HotelQuery, routeName: string): string {
  const lines = [...plans].sort((a, b) => a.day - b.day).map((row) => {
    const hotel = row.candidates[0]?.partner;
    return `${dateLabel(row.date)} · 1 noite · ${row.city} · ${hotel ? `${physicalId(hotel)} — ${hotel.name}` : 'Sem parceiro elegível cadastrado'} · ${row.action}${row.fallback ? ' · Fallback Conforto (cidade sem hotel Premium)' : ''}`;
  });
  return [`Solicitação de disponibilidade e bloqueio — ${routeName}`, `Início: ${dateLabel(query.startDate)}`,
    `${query.travelers} pessoas · ${query.rooms} quartos · ${query.roomType} · categoria ${query.category}`,
    'Favor confirmar disponibilidade, categoria, valores e condições. Esta consulta não efetua reservas.', ...lines].join('\n');
}
