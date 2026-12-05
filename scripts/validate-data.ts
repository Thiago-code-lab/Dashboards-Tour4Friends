import { readFile } from 'node:fs/promises';
import { validateDataset } from '../src/lib/validation/dataset';
import { analyze, DEFAULT_FILTERS } from '../src/lib/analytics/metrics';
import { forecastDataset } from '../src/lib/forecasting/dataset';

const results = await Promise.all(
  ['operacional-2027.json', 'historica-2026.json', 'relational-2027.json', 'demo.json'].map(async (file) => {
    const data = validateDataset(
      JSON.parse(await readFile(new URL(`../public/data/${file}`, import.meta.url), 'utf8')),
    );
    const filters =
      file.includes('2027')
        ? { ...DEFAULT_FILTERS, start: '2027-01-01', end: '2027-12-31' }
        : DEFAULT_FILTERS;
    const view = analyze(data, filters);
    const forecast = forecastDataset(data, filters);
    return {
      file,
      valid: true,
      currency: data.metadata.currency,
      entities: Object.fromEntries(
        Object.entries(data)
          .filter(([, value]) => Array.isArray(value))
          .map(([name, value]) => [name, (value as unknown[]).length]),
      ),
      kpis: {
        confirmed: view.confirmed.length,
        served: view.servedTravelers,
        departures: view.departures.length,
        occupancy: view.occupancy,
      },
      forecast: { selected: forecast.selected, sample: forecast.sample, reason: forecast.reason },
    };
  }),
);
process.stdout.write(JSON.stringify(results, null, 2) + '\n');
