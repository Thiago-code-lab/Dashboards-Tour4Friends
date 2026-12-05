import type { Dataset, Filters, Booking } from '../../types/domain';
import { matchesRoute } from '../analytics/route-scope';

export const ageBand = (age: number | undefined): string => age === undefined ? 'Não informado' :
  age < 40 ? '18–39' : age <= 55 ? '40–55' : age <= 70 ? '56–70' : '71+';
export const hotelCategoryLabel = (value: string | undefined): string =>
  value === 'Alternativa' ? 'Economica' : value ?? 'Não informada';
export const partnerServes = (partner: Dataset['partners'][number], routeId: string): boolean =>
  partner.routeIds?.includes(routeId) ?? partner.routeId === routeId;

export function matchesCustomer(customer: Dataset['customers'][number], filters: Filters): boolean {
  return (!filters.ageBand || filters.ageBand === 'all' || ageBand(customer.age) === filters.ageBand) &&
    (!filters.sex || filters.sex === 'all' || customer.sex === filters.sex) &&
    (!filters.state || filters.state === 'all' || customer.state === filters.state);
}

const scopeCache = new WeakMap<Dataset, Map<string, ReturnType<typeof buildScope>>>();
function buildScope(data: Dataset, filters: Filters) {
  const routes = new Map(data.routes.map((route) => [route.id,route]));
  const eligibleCustomers = new Set(data.customers.filter((customer) => matchesCustomer(customer,filters)).map((customer) => customer.id));
  const locality = filters.city && filters.city !== 'all' ? filters.city : null;
  const localityDepartures = locality ? new Set(data.allocations.filter((slot) => slot.locality === locality &&
    slot.date >= filters.start && slot.date <= filters.end).map((slot) => slot.departureId)) : null;
  const departures = data.departures.filter((departure) => matchesRoute(routes.get(departure.routeId)!,filters) &&
    departure.date >= filters.start && departure.date <= filters.end && (!localityDepartures || localityDepartures.has(departure.id)));
  const departureIds = new Set(departures.map((departure) => departure.id));
  const hasDemographics = [filters.ageBand,filters.sex,filters.state].some((value) => value && value !== 'all');
  const bookings = data.bookings.filter((booking) => departureIds.has(booking.departureId) &&
    (filters.category === 'all' || filters.category === booking.category) &&
    (!hasDemographics || booking.travelerIds.some((id) => eligibleCustomers.has(id))));
  const travelerIds = (booking: Booking): string[] => hasDemographics ? booking.travelerIds.filter((id) => eligibleCustomers.has(id)) : booking.travelerIds;
  const activeDepartureIds = new Set(bookings.filter((booking) => booking.status !== 'cancelled').map((booking) => booking.departureId));
  const restrictDepartures =
    (Boolean(data.metadata.datasetId) && filters.category !== 'all') ||
    hasDemographics ||
    Boolean(locality);
  return { bookings, travelerIds, eligibleCustomers,
    departures: restrictDepartures ? departures.filter((departure) => activeDepartureIds.has(departure.id)) : departures,
    restrictDepartures, locality, hasDemographics };
}

export function relationalScope(data: Dataset, filters: Filters) {
  let cache = scopeCache.get(data);
  if (!cache) { cache = new Map(); scopeCache.set(data,cache); }
  const key = JSON.stringify(filters);
  const previous = cache.get(key);
  if (previous) return previous;
  const result = buildScope(data,filters);
  if (cache.size >= 48) cache.delete(cache.keys().next().value!);
  cache.set(key,result);
  return result;
}
