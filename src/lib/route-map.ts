import type { Analysis } from './analytics/metrics';
import type { Dataset } from '../types/domain';
import { partnerServes } from './relational/scope';

export const LIMITED_CAPACITY_THRESHOLD = 20;
// Approximate city centres for schematic route display; never used for navigation.
const centers: readonly (readonly [number, number])[] = [
  [40.417,-3.704],[43.163,-1.238],[43.009,-1.320],[42.930,-1.505],
  [42.813,-1.645],[42.672,-1.814],[42.671,-2.032],[42.570,-2.192],
  [42.466,-2.445],[42.418,-2.734],[42.440,-2.954],[42.420,-3.191],
  [42.376,-3.437],[42.344,-3.697],[42.339,-3.925],[42.288,-4.139],
  [42.267,-4.405],[42.339,-4.601],[42.370,-4.889],[42.387,-5.144],
  [42.498,-5.417],[42.599,-5.568],[42.499,-5.809],[42.455,-6.055],
  [42.491,-6.343],[42.539,-6.519],[42.600,-6.726],[42.665,-6.945],
  [42.708,-7.043],[42.756,-7.240],[42.781,-7.414],[42.807,-7.615],
  [42.874,-7.869],[42.928,-8.161],[42.904,-8.363],[42.880,-8.545],
  [38.722,-9.139],[39.236,-8.687],[39.603,-8.409],[40.203,-8.410],
  [40.574,-8.444],[41.158,-8.629],[41.423,-8.673],[41.531,-8.619],
  [41.640,-8.650],[41.768,-8.584],[41.898,-8.625],[42.031,-8.645],
  [42.161,-8.620],[42.283,-8.609],[42.433,-8.644],[42.604,-8.643],
  [42.738,-8.660],[41.354,-8.744],[41.536,-8.783],[41.694,-8.831],
  [41.875,-8.837],[41.902,-8.874],[42.002,-8.875],[42.120,-8.850],
  [42.240,-8.720],[42.047,-8.644],
];
export const cityCoordinates = Object.fromEntries(centers.map((center, index) => [
  `CID-${String(index + 1).padStart(3, '0')}`, center,
]));
export type MapCity = { id: string; name: string; position: [number, number] };
export type MapRoute = { id: string; name: string; referenceOnly: boolean; cities: MapCity[] };

export function cityAvailability(view: Analysis, routeId: string, city: string, departureId: string) {
  return view.allocations.filter((slot) => slot.routeId === routeId && slot.locality === city &&
    (!departureId || slot.departureId === departureId));
}

export function cityPartners(data: Dataset, routeId: string, city: string) {
  return data.partners.filter((partner) => partnerServes(partner, routeId) && partner.locality === city);
}
