import type { Filters } from '../types/domain';
import { DEFAULT_FILTERS } from './analytics/metrics';

export type DemoSource = 'historical' | 'relational-2027';
export const RELATIONAL_FILTERS: Filters = {
  ...DEFAULT_FILTERS,
  start: '2026-12-01',
  end: '2027-12-31',
};
export function initialDemoSource(): DemoSource {
  try {
    return localStorage.getItem('t4f-demo-source') === 'historical'
      ? 'historical'
      : 'relational-2027';
  } catch {
    return 'relational-2027';
  }
}
export const preferencesKey = (source: DemoSource): string =>
  source === 'historical' ? 't4f-preferences-v1' : 't4f-preferences-relational-2027-v1';
export const sourceFilters = (source: DemoSource): Filters =>
  source === 'historical' ? DEFAULT_FILTERS : RELATIONAL_FILTERS;
