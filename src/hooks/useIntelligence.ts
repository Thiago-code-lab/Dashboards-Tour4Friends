import { useMemo } from 'react';
import { useAnalysis } from '../app/context';
import type { ForecastResult } from '../lib/forecasting/models';
import { seasonalAnalysis, cancellationAnalysis } from '../lib/analytics/statistics';

export function useIntelligence(forecast: ForecastResult) {
  const { data, filters } = useAnalysis();
  return useMemo(
    () => ({
      seasonality: seasonalAnalysis(forecast.history),
      cancellations: cancellationAnalysis(data, filters),
    }),
    [data, filters, forecast.history],
  );
}
