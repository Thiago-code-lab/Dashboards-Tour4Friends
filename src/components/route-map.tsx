import { useEffect, useMemo, useRef, useState } from 'react';
import type { Map as LeafletMap } from 'leaflet';
import 'leaflet/dist/leaflet.css';
import { useAnalysis } from '../app/context';
import { Panel } from './ui';
import { Dialog } from './dialog';
import itineraries from '../lib/map-itineraries.json';
import { cityAvailability, cityCoordinates, cityPartners, LIMITED_CAPACITY_THRESHOLD,
  type MapCity, type MapRoute } from '../lib/route-map';
import { dateLabel } from '../lib/format';
import { localityTravelers } from '../lib/relational/analytics';
import { hotelCategoryLabel } from '../lib/relational/scope';
import { hotelCommitments } from '../lib/hospitality/capacity';

const colors = ['#9a3412', '#1d4ed8', '#854d0e', '#6b21a8', '#075985', '#166534', '#334155'];
const dashes = ['', '12 6', '3 6', '14 5 3 5', '8 5', '2 5', '14 8'];

export function RouteMap() {
  const { data, view, filters } = useAnalysis();
  const [routeId, setRouteId] = useState('all');
  const [departureId, setDepartureId] = useState('');
  const [selection, setSelection] = useState<{ route: MapRoute; city: MapCity } | null>(null);
  const [mapError, setMapError] = useState('');
  const host = useRef<HTMLDivElement>(null);
  const map = useRef<LeafletMap | null>(null);
  const routes = useMemo(() => itineraries.flatMap((itinerary): MapRoute[] => {
    const route = view.routes.find((item) => item.id === itinerary.id);
    if (!route || (routeId !== 'all' && route.id !== routeId)) return [];
    return [{ id: route.id, name: route.shortName, referenceOnly: !data.routeNights?.some((stage) => stage.routeId === route.id),
      cities: itinerary.cities.map((city) => ({ ...city,
        position: [...cityCoordinates[city.id]!] as [number, number] })) }];
  }), [data.routeNights, view.routes, routeId]);
  useEffect(() => {
    let cancelled = false;
    let observer: ResizeObserver | undefined;
    void import('leaflet').then((L) => {
      if (cancelled || !host.current) return;
      const instance = L.map(host.current, { scrollWheelZoom: false, zoomControl: true });
      map.current = instance;
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
        maxZoom: 18,
      }).on('tileerror', () => setMapError('Mapa de fundo indisponível. Os percursos e a consulta por cidade continuam disponíveis.')).addTo(instance);
      const bounds: [number, number][] = [];
      for (const route of routes) {
        const index = itineraries.findIndex((item) => item.id === route.id);
        const points = route.cities.map((city) => city.position);
        bounds.push(...points);
        const line = L.polyline(points, { color: colors[index], weight: 4, dashArray: dashes[index] }).addTo(instance);
        const label = document.createElement('span');
        label.textContent = `${index + 1}. ${route.name}`;
        line.bindTooltip(label).on('click', (event: L.LeafletMouseEvent) => {
          const city = route.cities.reduce((nearest, candidate) =>
            event.latlng.distanceTo(candidate.position) < event.latlng.distanceTo(nearest.position) ? candidate : nearest);
          setSelection({ route, city });
        });
        for (const city of route.cities) {
          const marker = L.marker(city.position, { title: `${route.name}: ${city.name}`, keyboard: true,
            icon: L.divIcon({ className: 'route-city-marker', html: `<span>${index + 1}</span>`, iconSize: [22,22] }) });
          const cityLabel = document.createElement('span');
          cityLabel.textContent = `${route.name} · ${city.name}`;
          marker.bindTooltip(cityLabel).on('click', () => setSelection({ route, city })).addTo(instance);
        }
      }
      if (bounds.length) instance.fitBounds(bounds, { padding: [30,30], maxZoom: 10 });
      else instance.setView([41.5,-6.5], 6);
      observer = new ResizeObserver(() => instance.invalidateSize());
      observer.observe(host.current);
    }).catch(() => setMapError('Não foi possível abrir o mapa. Consulte os roteiros e cidades abaixo.'));
    return () => { cancelled = true; observer?.disconnect(); map.current?.remove(); map.current = null; };
  }, [routes]);
  const departures = view.departures.filter((item) => routes.some((route) => route.id === item.routeId));
  const selectedDeparture = departures.some((item) => item.id === departureId) ? departureId : '';
  return <Panel title="Caminhos até Santiago de Compostela" subtitle="Sete roteiros · Caminho Francês e Caminho Português">
    <div className="map-controls">
      <label>Roteiro no mapa<select aria-label="Roteiro no mapa" value={routeId} onChange={(event) => {
        setRouteId(event.target.value); setDepartureId(''); setSelection(null);
      }}><option value="all">Todos os roteiros</option>{view.routes.map((route) =>
        <option key={route.id} value={route.id}>{route.shortName}</option>)}</select></label>
      <label>Capacidade por saída<select aria-label="Saída no mapa" value={selectedDeparture}
        onChange={(event) => setDepartureId(event.target.value)}>
        <option value="">Todas, discriminadas por data</option>{departures.map((departure) =>
          <option key={departure.id} value={departure.id}>{departure.id} · {dateLabel(departure.date)}</option>)}
      </select></label>
    </div>
    <div ref={host} className="route-map" role="region" aria-label="Mapa interativo da Península Ibérica" />
    {mapError && <p role="status">{mapError}</p>}
    <p className="chart-footnote">Coordenadas aproximadas e ligações esquemáticas entre cidades; não usar para navegação.
      {routes.some((route) => route.referenceOnly) && 'Há percursos de referência sem etapas operacionais cadastradas. '}Filtros: {dateLabel(filters.start)} a {dateLabel(filters.end)}.</p>
    <details className="map-city-list"><summary>Consultar roteiros e cidades pelo teclado</summary>
      {routes.map((route) => <div key={route.id}><h3>{itineraries.findIndex((item) => item.id === route.id) + 1}. {route.name}</h3>
        <div className="flex flex-wrap gap-2">{route.cities.map((city) =>
          <button key={city.id} className="button small" onClick={() => setSelection({ route, city })}>{city.name}</button>)}
        </div></div>)}
    </details>
    {selection && <Dialog title={`${selection.route.name} · ${selection.city.name}`} onClose={() => setSelection(null)}>
      <CityCapacity routeId={selection.route.id} city={selection.city.name} departureId={selectedDeparture} />
      {selection.route.referenceOnly && <p>Percurso de referência. Não há etapas operacionais ou saídas cadastradas para Lisboa.</p>}
      <p className="mt-4">Dados simulados · {data.metadata.sourceFilename ?? 'Base relacional'} · {data.metadata.currency}.</p>
    </Dialog>}
  </Panel>;
}

function CityCapacity({ routeId, city, departureId }: { routeId: string; city: string; departureId: string }) {
  const { data, view } = useAnalysis();
  const slots = cityAvailability(view, routeId, city, departureId);
  const partners = cityPartners(data, routeId, city);
  const travelers = localityTravelers(data, view, routeId, city, departureId);
  const partnerMap = new Map(partners.map((partner) => [partner.id, partner]));
  const totalRooms = partners.reduce((sum, partner) => sum + (partner.rooms ?? 0), 0);
  const commitments = hotelCommitments(data);
  const highOccupancy = slots.some((slot) => {
    const partner = partnerMap.get(slot.partnerId);
    const rooms = partner && commitments.get(`${partner.sourceId ?? partner.id}:${slot.date}`)?.rooms;
    return rooms != null && partner?.rooms ? rooms / partner.rooms >= 0.8 : false;
  });
  const lowRoomSupply = partners.length > 0 && totalRooms > 0 && totalRooms <= 10;
  return <div className="space-y-4">
    <h3>Capacidade contratada por data e hospedagem</h3>
    <p>O limite de atenção é de {LIMITED_CAPACITY_THRESHOLD} vagas livres por hospedagem e data.
      A base informa vagas contratadas e quartos cadastrados; não informa leitos totais ou disponibilidade em tempo real.</p>
    {!slots.length && <p>Capacidade não informada para esta cidade no recorte selecionado.</p>}
    {slots.some((slot) => slot.available < LIMITED_CAPACITY_THRESHOLD) &&
      <p className="notice" role="status">⚠ Atenção: Capacidade limitada. Priorizar reserva.</p>}
    {(highOccupancy || lowRoomSupply) &&
      <p className="notice" role="status">⚠ Indicador de risco de lotação: {highOccupancy ? 'comprometimento a partir de 80% dos quartos cadastrados, somando todos os roteiros na mesma data' : ''}{highOccupancy && lowRoomSupply ? ' e ' : ''}{lowRoomSupply ? `apenas ${totalRooms} quartos cadastrados na localidade` : ''}.</p>}
    <ul className="space-y-2">{slots.map((slot) => <li key={slot.id}>
      <strong>{dateLabel(slot.date)} · {slot.partnerName}</strong>
      <p>{slot.capacity} vagas contratadas · {slot.committed} comprometidas · {slot.available} livres · {slot.confirmed ? 'Confirmado pelo hotel' : 'Confirmação pendente'}</p>
      {slot.partnerCategory && slot.partnerCategory !== slot.category &&
        <p>Categoria da reserva: {hotelCategoryLabel(slot.category)} · hospedagem: {hotelCategoryLabel(slot.partnerCategory)} (substituição prevista na base).</p>}
    </li>)}</ul>
    <h3>Hospedagens cadastradas</h3>
    {!partners.length && <p>Nenhuma hospedagem cadastrada para este roteiro e cidade.</p>}
    <ul>{partners.map((partner) => <li key={partner.id}>
      <strong>{partner.name}</strong> · {hotelCategoryLabel(partner.hotelCategory ?? partner.category)} · {partner.rooms ?? 'Quantidade não informada'} quartos cadastrados
    </li>)}</ul>
    <h3>Viajantes atendidos nesta localidade no período filtrado</h3>
    {!travelers.length && <p>Nenhum viajante confirmado nesta localidade para o recorte atual.</p>}
    {travelers.length > 0 && (
      <ul className="space-y-1">
        {travelers.map((traveler, index) => (
          <li key={`${traveler.bookingId}-${traveler.id}-${index}`}>
            <strong>{traveler.id} · {traveler.label}</strong> · {traveler.city ?? 'Origem não informada'}{traveler.state ? `/${traveler.state}` : ''} · {traveler.roomType} · Saída {traveler.departureId}
          </li>
        ))}
      </ul>
    )}
  </div>;
}
