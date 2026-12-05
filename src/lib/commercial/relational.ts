import type { Dataset } from '../../types/domain';
import type { QuoteSelection } from './quote';

export const commercialRouteByRelational: Readonly<Record<string, string>> = {
  'ROT-001': 'sjpp', 'ROT-002': 'astorga', 'ROT-003': 'sarria', 'ROT-004': 'lisboa',
  'ROT-005': 'porto-central', 'ROT-006': 'porto-costa', 'ROT-007': 'tui-valenca',
};
export const commercialCategoryByRelational = {
  Premium: 'Superior', Conforto: 'Standard', Alternativa: 'Econômico',
} as const;

export function customerQuote(data: Dataset, customerId: string): Partial<QuoteSelection> {
  const booking = data.bookings.filter((row) => row.customerId === customerId)
    .sort((a, b) => b.bookedAt.localeCompare(a.bookedAt))[0];
  const departure = data.departures.find((row) => row.id === booking?.departureId);
  if (booking && departure) return {
    routeId: commercialRouteByRelational[departure.routeId], startDate: departure.date,
    category: commercialCategoryByRelational[booking.category],
    occupancy: booking.occupancy ?? 'individual', travelers: booking.travelerIds.length,
  };
  const lead = data.leads.filter((row) => row.customerId === customerId)
    .sort((a, b) => b.createdAt.localeCompare(a.createdAt))[0];
  return lead ? { routeId: commercialRouteByRelational[lead.routeId],
    category: commercialCategoryByRelational[lead.category], startDate: '', travelers: 1 } : {};
}

export function relationalUnitPrice(data: Dataset, selection: QuoteSelection): number | null {
  if (!selection.startDate.startsWith('2027-') ||
      ![5, 6, 9, 10].includes(Number(selection.startDate.slice(5, 7)))) return null;
  const relationalId = Object.entries(commercialRouteByRelational)
    .find(([, commercialId]) => commercialId === selection.routeId)?.[0];
  return data.prices?.find((price) => price.routeId === relationalId &&
    commercialCategoryByRelational[price.category] === selection.category &&
    price.occupancy === selection.occupancy)?.unitCents ?? null;
}
