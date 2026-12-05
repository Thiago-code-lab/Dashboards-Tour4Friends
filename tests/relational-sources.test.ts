import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { buildRelationalDataset, tableNames } from '../src/lib/relational/ingest';
import { customerRows, hotelDirectory, localityTravelers } from '../src/lib/relational/analytics';
import { relationalScope } from '../src/lib/relational/scope';
import { analyze, DEFAULT_FILTERS } from '../src/lib/analytics/metrics';
import { validateDataset } from '../src/lib/validation/dataset';
import { cancellationAnalysis } from '../src/lib/analytics/statistics';
import { capacityPlan, concreteCapacity } from '../src/lib/forecasting/capacity';

const bundle = (source: string) => JSON.parse(readFileSync(`public/data/${source}.tables.json`, 'utf8'));
const operational = buildRelationalDataset(bundle('operacional-2027'));
const historical = buildRelationalDataset(bundle('historica-2026'));
const filters = { ...DEFAULT_FILTERS, start: '2027-01-01', end: '2027-12-31' };

describe('fontes relacionais completas', () => {
  it('normaliza as 17 tabelas de cada fonte e mantém hotéis físicos únicos', () => {
    expect(Object.keys(operational.metadata.importedTables!)).toHaveLength(tableNames.length);
    expect(operational.customers).toHaveLength(20);
    expect(operational.partners).toHaveLength(168);
    expect(new Set(operational.partners.map((partner) => partner.id)).size).toBe(168);
    expect(operational.cities).toHaveLength(62);
    expect(historical.customers).toHaveLength(40);
    expect(validateDataset(operational)).toEqual(operational);
    expect(validateDataset(historical)).toEqual(historical);
  });

  it('corrige a duração SJPP antes da importação sem mover datas de hospedagem', () => {
    const route = historical.routes.find((row) => row.id === 'ROT-001')!;
    const nights = historical.routeNights!.filter((row) => row.routeId === route.id);
    expect(route.days).toBe(42);
    expect(nights.reduce((total, row) => total + row.nights, 0)).toBe(41);
    expect(Math.max(...nights.map((row) => row.day + row.nights - 1))).toBe(41);
  });

  it('recusa tabelas ausentes, chaves duplicadas e vínculos órfãos sem alterar a base anterior', () => {
    const missing = bundle('historica-2026');
    delete missing.tables.grupo;
    expect(() => buildRelationalDataset(missing)).toThrow(/grupo/);
    const duplicate = bundle('historica-2026');
    duplicate.tables.cliente.push(duplicate.tables.cliente[0]);
    expect(() => buildRelationalDataset(duplicate)).toThrow(/duplicada/);
    const orphan = bundle('historica-2026');
    orphan.tables.reserva_viajante[0].codigo_cliente = 'CLI-INEXISTENTE';
    expect(() => buildRelationalDataset(orphan)).toThrow(/órfão/);
    expect(historical.customers).toHaveLength(40);
  });

  it('converte quartos triplos em quartos, sem contar três pessoas como três quartos', () => {
    const input = bundle('historica-2026');
    const id = input.tables.reserva[0].codigo_reserva;
    const travelers = input.tables.reserva_viajante.filter((row: Record<string, string>) => row.codigo_reserva === id);
    travelers.forEach((row: Record<string, string>) => { row.tipo_quarto = 'triplo'; });
    const booking = buildRelationalDataset(input).bookings.find((row) => row.id === id)!;
    expect(booking.roomCount).toBe(Math.ceil(travelers.length / 3));
  });
});

describe('cruzamentos no mesmo recorte', () => {
  it('aplica roteiro, categoria e perfil em AND para clientes, viajantes e avaliações', () => {
    const selection = { ...filters, route: 'ROT-002', category: 'Premium' as const, sex: 'M' as const };
    const view = analyze(operational, selection);
    const rows = customerRows(operational, selection);
    const departures = new Map(operational.departures.map((row) => [row.id, row]));
    const customers = new Map(operational.customers.map((row) => [row.id, row]));
    expect(view.confirmed.length).toBeGreaterThan(0);
    expect(view.confirmed.every((row) => row.category === 'Premium' && departures.get(row.departureId)?.routeId === 'ROT-002')).toBe(true);
    expect(view.confirmed.flatMap((row) => row.travelerIds).every((id) => customers.get(id)?.sex === 'M')).toBe(true);
    expect(rows.every((row) => row.sex === 'M' && row.bookings > 0)).toBe(true);
    expect(view.feedback.every((row) => !row.customerId || customers.get(row.customerId)?.sex === 'M')).toBe(true);
  });

  it('um recorte sem viagens também esvazia a tabela de clientes e o mapa', () => {
    const selection = { ...filters, city: 'Cidade inexistente' };
    const view = analyze(operational, selection);
    expect(view.servedTravelers).toBe(0);
    expect(customerRows(operational, selection)).toEqual([]);
    expect(localityTravelers(operational, view, 'ROT-002', 'Astorga')).toEqual([]);
    expect(cancellationAnalysis(operational, selection).n).toBe(0);
    const plan = capacityPlan(operational, selection, [{ month: '2027-10', predicted: 3 }]);
    expect(plan[0].committed).toBe(0);
    expect(plan[0].scheduledCapacity).toBe(0);
    expect(concreteCapacity(operational, selection, ['2027-10'])).toEqual([]);
  });

  it('mantém no diretório parceiros cadastrados sem utilização', () => {
    const selection = { ...filters, start: '2027-12-01' };
    const directory = hotelDirectory(operational, analyze(operational, selection), selection);
    expect(directory).toHaveLength(168);
    expect(directory.every((row) => !row.occupied)).toBe(true);
  });

  it('não duplica o pagamento do titular entre acompanhantes', () => {
    const selection = { ...filters, start: '2026-01-01', end: '2026-12-31' };
    const rows = customerRows(historical, selection);
    const scope = relationalScope(historical, selection);
    const ids = new Set(scope.bookings.map((row) => row.id));
    const payments = historical.payments.filter((row) => ids.has(row.bookingId));
    expect(rows.reduce((total, row) => total + (row.paid ?? 0), 0)).toBeCloseTo(payments.reduce((total, row) => total + row.amount, 0), 6);
  });
});
