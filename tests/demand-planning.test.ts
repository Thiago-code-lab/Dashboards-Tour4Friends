import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { validateDataset } from '../src/lib/validation/dataset';
import { forecastDataset } from '../src/lib/forecasting/dataset';
import { concreteCapacity, scheduledCapacityPlan, scheduledPlanningMonths } from '../src/lib/forecasting/capacity';
import { DEFAULT_FILTERS } from '../src/lib/analytics/metrics';

const data = validateDataset(JSON.parse(readFileSync('public/data/operacional-2027.json', 'utf8')));
const filters = { ...DEFAULT_FILTERS, start: '2027-01-01', end: '2027-12-31' };

describe('planejamento independente da elegibilidade da previsão', () => {
  it('mostra compromissos reais com apenas cinco meses de histórico, sem inventar uma previsão', () => {
    expect(forecastDataset(data, filters).predictions).toEqual([]);
    const months = scheduledPlanningMonths(data, filters);
    const plan = scheduledCapacityPlan(data, filters);
    expect(months.length).toBeGreaterThan(0);
    expect(plan.reduce((total, row) => total + row.committed, 0)).toBe(10);
    expect(plan.every((row) => row.predicted === null && row.simulated === null)).toBe(true);
    expect(concreteCapacity(data, filters, months, 0, true).length).toBeGreaterThan(0);
  });

  it('preserva a interseção dos filtros e não busca compromissos fora do período', () => {
    expect(scheduledCapacityPlan(data, { ...filters, city: 'Cidade inexistente' })).toEqual([]);
    expect(scheduledCapacityPlan(data, { ...filters, end: '2027-09-30' })).toEqual([]);
    const oct = data.departures.filter((row) => row.date > data.metadata.historyEnd).sort((a, b) => a.date.localeCompare(b.date));
    const selection = { ...filters, start: oct[0].date, end: oct[0].date, route: oct[0].routeId };
    const expected = data.bookings.filter((row) => row.status === 'confirmed' &&
      data.departures.some((departure) => departure.id === row.departureId && departure.date === selection.start && departure.routeId === selection.route))
      .reduce((total, row) => total + row.travelerIds.length, 0);
    expect(scheduledCapacityPlan(data, selection).reduce((total, row) => total + row.committed, 0)).toBe(expected);
  });

  it('simula capacidade sem transformar confirmados em projeção', () => {
    const base = scheduledCapacityPlan(data, filters);
    const scenario = scheduledCapacityPlan(data, filters, { extraPerDeparture: 5, contractedPercent: -30 });
    expect(scenario[0].committed).toBe(base[0].committed);
    expect(scenario[0].simulatedCapacity).toBeGreaterThan(base[0].scheduledCapacity);
    expect(scenario[0].simulatedBedNights).toBeLessThan(base[0].contractedBedNights);
    expect(scenario[0].predicted).toBeNull();
  });
});
