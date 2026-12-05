import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { describe, expect, it } from 'vitest';
import { validateDataset } from '../src/lib/validation/dataset';
import { addDays, blockingRecommendation, capacitySource, contactRequest, hotelCommitments,
  hotelQuerySchema, planHotelStays, roomStatus, structuralCapacity, type HotelQuery } from '../src/lib/hospitality/capacity';

const data = validateDataset(JSON.parse(readFileSync('public/data/relational-2027.json', 'utf8')));
const query: HotelQuery = { routeId: 'ROT-001', startDate: '2027-05-01', travelers: 2, rooms: 1,
  roomType: 'Duplo casal', category: 'Premium' };

describe('Capacidade hoteleira e plano por data', () => {
  it('preserva os 109 registros, cinco caminhos e a proveniência do XLSX', () => {
    expect(capacitySource.records).toHaveLength(109);
    expect(new Set(capacitySource.records.map((row) => row.sheet)).size).toBe(5);
    expect(createHash('sha256').update(readFileSync(`public/data/${capacitySource.source}`)).digest('hex')).toBe(capacitySource.sha256);
    expect(structuralCapacity('ROT-001', 'Roncesvalles', 'Espanha')?.score).toBe(1);
    expect(structuralCapacity('ROT-003', 'Sarria', 'Espanha')?.score).toBe(4);
    expect(structuralCapacity('ROT-001', 'Nájera', 'Espanha')?.score).toBe(2);
    expect(structuralCapacity('ROT-001', 'Madrid', 'Espanha')).toBeNull();
  });
  it('expande todas as noites e exclui o retorno, incluindo virada de mês', () => {
    for (const route of data.routes) {
      const plan = planHotelStays(data, { ...query, routeId: route.id });
      expect(plan).toHaveLength(route.days === null ? 0 : route.days - 1);
      if (!route.days) continue;
      expect(new Set(plan.map((row) => row.date)).size).toBe(plan.length);
      expect(plan[0].date).toBe(query.startDate);
      expect(plan.at(-1)?.date).toBe(addDays(query.startDate, route.days - 2));
    }
    expect(planHotelStays(data, query)[2].stageLabel).toBe('Etapa 1');
  });
  it('sugere apenas hotéis vinculados e torna explícito o fallback Conforto', () => {
    const plans = planHotelStays(data, query);
    const fallback = plans.find((row) => row.city === 'Foncebadón')!;
    expect(fallback.structural?.score).toBe(1);
    expect(fallback.fallback).toBe(true);
    expect(fallback.candidates.every((row) => row.partner.hotelCategory === 'Conforto')).toBe(true);
    expect(plans.flatMap((row) => row.candidates).every((row) => row.partner.routeId === query.routeId)).toBe(true);
    expect(blockingRecommendation(plans, query.startDate)?.days).toBe(180);
    expect(contactRequest(plans, query, 'Francês')).toContain('Fallback Conforto');
  });
  it('soma compromissos de um hotel físico entre roteiros sem duplicar quartos cadastrados', () => {
    const fixture = structuredClone(data);
    const primary = fixture.partners.find((partner) => fixture.partners.some((other) =>
      other.id !== partner.id && other.sourceId === partner.sourceId))!;
    const other = fixture.partners.find((partner) => partner.id !== primary.id && partner.sourceId === primary.sourceId)!;
    fixture.allocations = [primary, other].map((partner, index) => ({ ...data.allocations[0],
      id: `A${index}`, partnerId: partner.id, departureId: `D${index}`, date: '2027-05-10' }));
    fixture.bookings = [3, 2].map((count, index) => ({ ...data.bookings[0], id: `B${index}`,
      departureId: `D${index}`, status: 'confirmed', travelerIds: Array.from({ length: count }, (_, i) => `C${index}-${i}`), roomCount: index === 0 ? 2 : 1 }));
    expect(hotelCommitments(fixture).get(`${primary.sourceId}:2027-05-10`)).toEqual({ travelers: 5, rooms: 3 });
    expect(hotelCommitments(fixture).has(`${primary.sourceId}:2027-05-11`)).toBe(false);
  });
  it('distingue zero, lotação, superlotação e quartos desconhecidos', () => {
    expect(roomStatus(1, 10, 0)).toBe('Livre na base T4F');
    expect(roomStatus(4, 10, 2)).toBe('Boa capacidade na base T4F');
    expect(roomStatus(10, 10, 2)).toBe('Lotado após esta consulta');
    expect(roomStatus(11, 10, 2)).toBe('Superlotação projetada');
    expect(roomStatus(null, 10, null)).toBe('Quartos a confirmar');
    const fixture = structuredClone(data);
    fixture.bookings.forEach((row) => { delete row.roomCount; });
    const knownAllocation = fixture.allocations[0];
    const partner = fixture.partners.find((row) => row.id === knownAllocation.partnerId)!;
    expect(hotelCommitments(fixture).get(`${partner.sourceId}:${knownAllocation.date}`)?.rooms).toBeNull();
  });
  it('rejeita quartos insuficientes, datas inválidas e calendários fora do roteiro', () => {
    expect(hotelQuerySchema.safeParse({ ...query, travelers: 10, rooms: 1 }).success).toBe(false);
    expect(hotelQuerySchema.safeParse({ ...query, startDate: '2027-02-30' }).success).toBe(false);
    const fixture = structuredClone(data);
    fixture.routeNights![0].day = 40;
    expect(() => validateDataset(fixture)).toThrow('pernoite');
  });
});
