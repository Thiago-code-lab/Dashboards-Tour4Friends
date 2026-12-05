import type { Dataset, Filters } from '../../types/domain';
import type { Analysis } from '../analytics/metrics';
import { ageBand, hotelCategoryLabel, matchesCustomer, partnerServes, relationalScope } from './scope';
import { hotelCommitments } from '../hospitality/capacity';
import { mean, sum } from '../format';

export type Customer = Dataset['customers'][number];
export type CustomerRow = ReturnType<typeof customerRows>[number];
export function customerRows(data: Dataset, filters: Filters) {
  const scope = relationalScope(data,filters);
  const routes = new Map(data.routes.map((row) => [row.id,row]));
  const departures = new Map(data.departures.map((row) => [row.id,row]));
  const payments = Map.groupBy(data.payments,(row) => row.bookingId);
  const feedback = Map.groupBy(data.feedback,(row) => row.bookingId);
  const byCustomer = new Map<string, Dataset['bookings']>();
  for (const booking of scope.bookings) for (const id of scope.travelerIds(booking)) {
    const rows = byCustomer.get(id) ?? []; rows.push(booking); byCustomer.set(id,rows);
  }
  return data.customers.filter((customer) => matchesCustomer(customer,filters) && byCustomer.has(customer.id)).map((customer) => {
    const bookings = byCustomer.get(customer.id) ?? [];
    const owned = bookings.filter((booking) => booking.customerId === customer.id);
    const ratings = bookings.flatMap((booking) => (feedback.get(booking.id) ?? [])
      .filter((row) => !row.customerId || row.customerId === customer.id));
    const paid = sum(owned.flatMap((booking) => payments.get(booking.id) ?? []),(row) => row.amount);
    return { ...customer, bookings: bookings.length, tripIds: bookings.map((booking) => booking.departureId),
      ageBand: ageBand(customer.age), routes: [...new Set(bookings.map((booking) => routes.get(departures.get(booking.departureId)!.routeId)!.shortName))],
      categories: [...new Set(bookings.map((booking) => hotelCategoryLabel(booking.category)))],
      roomTypes: [...new Set(bookings.flatMap((booking) => booking.travelerRooms?.filter((row) => row.customerId === customer.id).map((row) => row.type) ?? []))],
      travelKinds: [...new Set(bookings.map((booking) => departures.get(booking.departureId)!.travelKind ?? 'Não informada'))],
      paid: owned.length ? paid : null,
      pending: owned.length ? Math.max(0,sum(owned.filter((booking) => booking.status !== 'cancelled'),(booking) => booking.totalAmount)-paid) : null,
      overall: mean(ratings.map((row) => row.nps)), service: mean(ratings.map((row) => row.service)),
      accommodation: mean(ratings.map((row) => row.accommodation)), logistics: mean(ratings.map((row) => row.logistics)),
    };
  });
}

export function localityTravelers(data: Dataset, view: Analysis, routeId: string, city: string, departureId = '') {
  const departures = new Set(view.allocations.filter((slot) => slot.routeId === routeId && slot.locality === city &&
    (!departureId || slot.departureId === departureId)).map((slot) => slot.departureId));
  const customers = new Map(data.customers.map((row) => [row.id,row]));
  return view.confirmed.filter((booking) => departures.has(booking.departureId)).flatMap((booking) =>
    booking.travelerIds.map((id) => ({ ...customers.get(id)!, bookingId: booking.id, departureId: booking.departureId,
      roomType: booking.travelerRooms?.find((row) => row.customerId === id)?.type ?? 'Não informado' })));
}

export function hotelDirectory(data: Dataset, view: Analysis, filters: Filters) {
  const routeMap = new Map(data.routes.map((route) => [route.id,route]));
  const slots = Map.groupBy(view.allocations,(row) => row.partnerId);
  const bookings = Map.groupBy(view.confirmed,(row) => row.departureId);
  const commitments = hotelCommitments(data);
  return data.partners.filter((partner) => (!filters.city || filters.city === 'all' || partner.locality === filters.city) &&
    ((filters.route === 'all' && filters.modality === 'all') ||
      view.routes.some((route) => partnerServes(partner,route.id)))).map((partner) => {
    const used = slots.get(partner.id) ?? [];
    const clients = new Set(used.flatMap((slot) => (bookings.get(slot.departureId) ?? [])
      .filter((booking) => booking.category === slot.category).flatMap((booking) => booking.travelerIds)));
    const ratios = used.flatMap((slot) => {
      const rooms = commitments.get(`${partner.sourceId ?? partner.id}:${slot.date}`)?.rooms;
      return rooms == null || !partner.rooms ? [] : [rooms / partner.rooms * 100];
    });
    const occupied = used.length > 0;
    return { ...partner, categoryLabel: hotelCategoryLabel(partner.hotelCategory ?? partner.category),
      routes: (partner.routeIds ?? (partner.routeId ? [partner.routeId] : [])).map((id) => routeMap.get(id)?.shortName ?? id),
      nights: new Set(used.map((slot) => slot.date)).size, contracted: sum(used,(slot) => slot.capacity),
      committed: sum(used,(slot) => slot.committed), clients: [...clients], occupied,
      occupancy: ratios.length ? Math.max(...ratios) : occupied ? null : 0,
      fallback: used.some((slot) => slot.category === 'Premium' && slot.partnerCategory === 'Conforto') };
  });
}

export function frequencies(values: string[]) {
  const counts = new Map<string,number>();
  for (const value of values) counts.set(value,(counts.get(value) ?? 0)+1);
  return [...counts].map(([name,value]) => ({ name,value })).sort((a,b) => b.value-a.value);
}

export function customerPanorama(data: Dataset, view: Analysis) {
  const ids = new Set(view.confirmed.flatMap((booking) => booking.travelerIds));
  const customers = data.customers.filter((customer) => ids.has(customer.id));
  const departures = new Map(data.departures.map((row) => [row.id,row]));
  return { customers, count: customers.length,
    sexes: frequencies(customers.map((row) => row.sex === 'F' ? 'Feminino' : row.sex === 'M' ? 'Masculino' : 'Não informado')),
    ages: frequencies(customers.map((row) => ageBand(row.age))),
    origins: frequencies(customers.map((row) => row.city ?? 'Não informada')),
    categories: frequencies(view.confirmed.flatMap((booking) => booking.travelerIds.map(() => hotelCategoryLabel(booking.category)))),
    rooms: frequencies(view.confirmed.flatMap((booking) => booking.travelerIds.map((id) => booking.travelerRooms?.find((row) => row.customerId === id)?.type ?? 'Não informado'))),
    travelKinds: frequencies(view.confirmed.flatMap((booking) => booking.travelerIds.map(() =>
      ({ individual: 'Sozinho', casal: 'Casal', grupo: 'Grupo' } as Record<string,string>)[departures.get(booking.departureId)!.travelKind ?? ''] ?? 'Não informada'))),
  };
}
