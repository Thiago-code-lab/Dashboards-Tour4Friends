import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { validateDataset } from '../src/lib/validation/dataset';
import { analyze } from '../src/lib/analytics/metrics';
import { forecastDataset } from '../src/lib/forecasting/dataset';
import { RELATIONAL_FILTERS } from '../src/lib/data-source';
import { money, compactMoney } from '../src/lib/format';
import { deriveAlerts } from '../src/lib/analytics/alerts';
import { DEFAULT_THRESHOLDS } from '../src/lib/analytics/metrics';

const raw = JSON.parse(
  readFileSync(new URL('../public/data/relational-2027/dataset.json', import.meta.url), 'utf8'),
);
const data = validateDataset(raw);

describe('Base relacional 2027', () => {
  it('reconcilia contagens e totais de controle da entrega SQL', () => {
    const view = analyze(data, RELATIONAL_FILTERS);
    expect(data.routes).toHaveLength(7);
    expect(data.customers).toHaveLength(20);
    expect(data.partners).toHaveLength(168);
    expect(data.allocations).toHaveLength(350);
    expect(view.bookings).toHaveLength(20);
    expect(view.confirmed).toHaveLength(18);
    expect(view.leads).toHaveLength(20);
    expect(view.feedback).toHaveLength(20);
    expect(view.travelers).toBe(35);
    expect(view.totalRevenue).toBe(80530);
    expect(view.paid).toBe(80530);
    expect(view.pipeline).toBe(7400);
    expect(view.cost).toBeCloseTo(35172);
    expect(view.nps).toBe(50);
    for (const month of view.monthly) expect(month.cost).toBeCloseTo(month.revenue * 0.4);
    const alerts = deriveAlerts(data, RELATIONAL_FILTERS, DEFAULT_THRESHOLDS);
    expect(alerts.some((alert) => alert.departureId === 'SAI-014')).toBe(false);
    expect(alerts.some((alert) => alert.departureId === 'SAI-013')).toBe(true);
  });

  it('preserva Lisboa sem inventar duração, etapas ou vendas', () => {
    const lisboa = data.routes.find((route) => route.id === 'ROT-004')!;
    expect(lisboa.days).toBeNull();
    expect(lisboa.distanceKm).toBeNull();
    expect(lisboa.stages).toEqual([]);
    expect(data.departures.some((departure) => departure.routeId === lisboa.id)).toBe(false);
  });

  it('mantém muitos roteiros por hotel e separa categoria contratada da hospedada', () => {
    expect(data.partners.some((partner) => (partner.routeIds?.length ?? 0) > 1)).toBe(true);
    const substitutions = data.allocations.filter((row) => row.hotelCategory !== row.category);
    expect(substitutions.length).toBeGreaterThan(0);
    expect(
      substitutions.every((row) => row.category === 'Premium' && row.hotelCategory === 'Conforto'),
    ).toBe(true);
    const occupancy = analyze(data, RELATIONAL_FILTERS).allocations;
    expect(occupancy.every((slot) => slot.shortage === 0)).toBe(true);
  });

  it('não produz previsão nem meses históricos inventados', () => {
    const forecast = forecastDataset(data, RELATIONAL_FILTERS);
    expect(forecast.history.map((point) => point.month)).toEqual([
      '2027-05',
      '2027-06',
      '2027-07',
      '2027-08',
      '2027-09',
    ]);
    expect(forecast.selected).toBeNull();
    expect(forecast.predictions).toEqual([]);
  });

  it('isola caminhos e conserva moeda no formato financeiro', () => {
    const french = analyze(data, { ...RELATIONAL_FILTERS, way: 'Francês' });
    expect(french.routes.map((route) => route.id)).toEqual(['ROT-001', 'ROT-002', 'ROT-003']);
    expect(money(1530, 'EUR')).toContain('€');
    expect(money(1530)).toContain('R$');
    expect(compactMoney(80000, 'EUR')).toContain('€');
  });

  it('rejeita relações corrompidas e pagamento acima do contratado', () => {
    const invalidPartner = structuredClone(raw);
    invalidPartner.partners.find(
      (row: { id: string }) => row.id === data.allocations[0].partnerId,
    ).routeIds = [];
    expect(() => validateDataset(invalidPartner)).toThrow('hospedagem/saída incompatíveis');
    const invalidPayment = structuredClone(raw);
    invalidPayment.payments[0].amount = 10000000;
    expect(() => validateDataset(invalidPayment)).toThrow('pagamentos excedem');
  });
});
