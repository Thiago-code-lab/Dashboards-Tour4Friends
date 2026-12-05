import { readFileSync, mkdirSync, writeFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { analyze, DEFAULT_FILTERS } from '../src/lib/analytics/metrics';
import { validateDataset } from '../src/lib/validation/dataset';
import { forecastDataset } from '../src/lib/forecasting/dataset';
import { seasonalAnalysis, cancellationAnalysis } from '../src/lib/analytics/statistics';
import { capacityPlan } from '../src/lib/forecasting/capacity';
const data = validateDataset(JSON.parse(readFileSync('public/data/operacional-2027.json', 'utf8')));
const filters = { ...DEFAULT_FILTERS, start: '2027-01-01', end: '2027-12-31' };
const view = analyze(data, filters);
const forecast = forecastDataset(data, filters);
mkdirSync('artifacts/qa-final', { recursive: true });
writeFileSync(
  'artifacts/qa-final/report-data.json',
  JSON.stringify(
    {
      metadata: data.metadata,
      datasetSha256: createHash('sha256')
        .update(readFileSync('public/data/operacional-2027.json'))
        .digest('hex'),
      filters,
      counts: Object.fromEntries(
        Object.entries(data)
          .filter(([, value]) => Array.isArray(value))
          .map(([name, value]) => [name, (value as unknown[]).length]),
      ),
      kpis: {
        bookings: view.bookings.length,
        confirmed: view.confirmed.length,
        departures: view.departures.length,
        travelers: view.travelers,
        servedTravelers: view.servedTravelers,
        occupancy: view.occupancy,
        cancellation: view.cancellationRate,
      },
      forecast,
      routes: view.routeStats,
      plan: capacityPlan(data, filters, forecast.predictions),
      seasonal: seasonalAnalysis(forecast.history),
      cancellations: cancellationAnalysis(data, filters),
    },
    null,
    2,
  ),
);
process.stdout.write(
  'Dados do relatório acadêmico recalculados em artifacts/qa-final/report-data.json.\n',
);
