import { useMemo, useState } from 'react';
import { BedDouble, CalendarClock, CircleAlert, Layers } from 'lucide-react';
import { useAnalysis } from '../app/context';
import { PageHeading, GlobalFilters } from './layout';
import { DataTable, Kpi, Panel } from './ui';
import { dateLabel, number, percent, sum } from '../lib/format';
import { exportCsv } from '../lib/csv';
import {
  blockingRecommendation,
  hotelCategories,
  hotelQuerySchema,
  planHotelStays,
  type HotelCategory,
  type HotelQuery,
  type StayPlan,
} from '../lib/hospitality/capacity';
import {
  CapacityScore,
  ContactHotels,
  HotelName,
  HotelOccupancy,
  planExport,
  StructuralCapacityPanel,
} from './hotel-capacity-details';

const internalCategory = (value: HotelCategory): string =>
  value === 'Economica' ? 'Alternativa' : value;
const displayedCategory = (value: string): string =>
  value === 'Alternativa' ? 'Economica' : value;

export function HotelCapacityDashboard() {
  const { data, view, filters, setFilters } = useAnalysis();
  const [localRoute, setLocalRoute] = useState(data.routes[0]?.id ?? '');
  const [localCategory, setLocalCategory] = useState<HotelCategory>(
    () => displayedCategory(data.allocations[0]?.category ?? 'Conforto') as HotelCategory,
  );
  const [startDate, setStartDate] = useState(data.departures[0]?.date ?? '2027-05-01');
  const [travelers, setTravelers] = useState(2);
  const [rooms, setRooms] = useState(1);
  const [roomType, setRoomType] = useState<HotelQuery['roomType']>('Duplo casal');
  const [upcoming, setUpcoming] = useState(false);
  const [showContacts, setShowContacts] = useState<StayPlan[] | null>(null);
  const [statusFilter, setStatusFilter] = useState('all');
  const routeId = filters.route === 'all' ? localRoute : filters.route;
  const category = (
    filters.category === 'all' ? localCategory : displayedCategory(filters.category)
  ) as HotelCategory;
  const query = useMemo(
    () => hotelQuerySchema.safeParse({ routeId, startDate, travelers, rooms, roomType, category }),
    [routeId, startDate, travelers, rooms, roomType, category],
  );
  const plans = useMemo(
    () => (query.success ? planHotelStays(data, query.data) : []),
    [data, query],
  );
  const prioritized = useMemo(
    () => [...plans].sort((a, b) => a.priority - b.priority || a.day - b.day),
    [plans],
  );
  const visiblePlans = prioritized.filter(
    (row) =>
      statusFilter === 'all' ||
      (row.candidates[0]?.status ?? 'Sem parceiro elegível') === statusFilter,
  );
  const slots = view.allocations.filter(
    (slot) =>
      slot.routeId === routeId &&
      slot.category === internalCategory(category) &&
      (!upcoming || slot.date >= data.metadata.referenceDate),
  );
  const committed = sum(slots, (slot) => slot.committed),
    capacity = sum(slots, (slot) => slot.capacity);
  const critical = new Set(
    plans
      .filter(
        (row) =>
          (row.structural?.score ?? 6) <= 2 || (row.candidates[0]?.projectedOccupancy ?? 0) > 85,
      )
      .map((row) => row.stage),
  ).size;
  const recommendation = query.success ? blockingRecommendation(plans, startDate) : null;
  const route = data.routes.find((item) => item.id === routeId);
  const statuses = [
    ...new Set(plans.map((row) => row.candidates[0]?.status ?? 'Sem parceiro elegível')),
  ];
  const knownBalances = plans.flatMap((row) =>
    row.candidates[0]?.availableRooms == null ? [] : [row.candidates[0].availableRooms],
  );
  const balanceDetail = knownBalances.length
    ? `${sum(knownBalances, (value) => value)} quartos-noite de saldo cadastral${knownBalances.length < plans.length ? ' (parcial)' : ''}`
    : 'Saldo de quartos não informado';
  return (
    <>
      <PageHeading
        eyebrow="PLANEJAMENTO DE HOSPEDAGENS"
        title="Hospedagens e capacidade"
        description="Compare a capacidade das cidades, consulte o comprometimento dos hotéis e organize os contactos para cada noite da viagem."
      />
      <GlobalFilters categoryLabels={{ Alternativa: 'Economica' }} />
      <Panel
        title="Consulta de viagem do cliente"
        subtitle="Simulação de uma nova viagem · não grava reservas ou bloqueios"
      >
        <div className="hotel-query-grid">
          <label>
            Roteiro da consulta
            <select
              aria-label="Roteiro da consulta"
              value={routeId}
              onChange={(event) => {
                setLocalRoute(event.target.value);
                setStatusFilter('all');
                setFilters({ ...filters, route: event.target.value });
              }}
            >
              {data.routes.map((item) => (
                <option key={item.id} value={item.id}>
                  {item.shortName}
                </option>
              ))}
            </select>
          </label>
          <label>
            Data de início desejada pelo cliente
            <input
              type="date"
              min="2027-01-01"
              max="2027-12-31"
              aria-label="Data de início desejada pelo cliente"
              value={startDate}
              onChange={(event) => setStartDate(event.target.value)}
            />
          </label>
          <label>
            Viajantes
            <input
              aria-label="Viajantes da consulta"
              type="number"
              min="1"
              max="100"
              value={Number.isNaN(travelers) ? '' : travelers}
              onChange={(event) => setTravelers(event.target.valueAsNumber)}
            />
          </label>
          <label>
            Quartos solicitados
            <input
              aria-label="Quartos solicitados"
              type="number"
              min="1"
              max="100"
              value={Number.isNaN(rooms) ? '' : rooms}
              onChange={(event) => setRooms(event.target.valueAsNumber)}
            />
          </label>
          <label>
            Tipo de quarto
            <select
              aria-label="Tipo de quarto da consulta"
              value={roomType}
              onChange={(event) => setRoomType(event.target.value as HotelQuery['roomType'])}
            >
              {['Individual', 'Duplo casal', 'Duplo twin', 'Misto'].map((type) => (
                <option key={type}>{type}</option>
              ))}
            </select>
          </label>
          <label>
            Categoria pretendida
            <select
              aria-label="Categoria pretendida"
              value={category}
              onChange={(event) => {
                const next = event.target.value as HotelCategory;
                setLocalCategory(next);
                setFilters({ ...filters, category: internalCategory(next) });
              }}
            >
              {hotelCategories.map((item) => (
                <option key={item}>{item}</option>
              ))}
            </select>
          </label>
        </div>
        {!query.success && (
          <p className="notice error-notice" role="alert">
            {query.error.issues.map((issue) => issue.message).join(' ')}
          </p>
        )}
        <p className="panel-note">
          Quartos livres na base = quartos cadastrados − quartos comprometidos com viajantes T4F na
          mesma data, somando todos os roteiros. A projeção acrescenta esta nova consulta. Ocupações
          de outros operadores não são conhecidas: confirme o saldo com o hotel antes de reservar.
          Vagas (pessoas) e quartos são medidos separadamente.
        </p>
        <p className="panel-note">
          {route?.shortName} · {plans.length} noites calculadas
          {route?.days
            ? ` · ${route.days} dias de viagem; último dia sem pernoite`
            : ' · duração e etapas operacionais pendentes'}
          . As datas da consulta são calculadas a partir da partida; o período global filtra os
          contratos históricos abaixo.
        </p>
      </Panel>
      <div className="kpi-grid">
        <Kpi
          label="Ocupação contratada"
          value={percent(capacity ? (committed / capacity) * 100 : null)}
          detail={`${committed} / ${capacity} vagas-noite no recorte`}
          icon={BedDouble}
          help="Vagas de pessoas comprometidas divididas pelas vagas contratadas nas mesmas saídas, datas e categoria. Não divide pessoas por quartos."
        />
        <Kpi
          label="Disponibilidade livre"
          value={slots.length ? number(sum(slots, (slot) => slot.available)) : '—'}
          detail={balanceDetail}
          icon={Layers}
          help="Valor principal: vagas-noite livres nos contratos. O detalhe é o saldo dos hotéis recomendados por noite, antes da nova consulta, sujeito à confirmação externa. Noites sem dados não entram na soma."
        />
        <Kpi
          label="Etapas críticas"
          value={number(critical)}
          detail="Nota 1 ou 2, ou projeção acima de 85%"
          icon={CircleAlert}
          tone="orange"
          help="Etapas distintas da consulta com gargalo estrutural ou comprometimento projetado de quartos acima de 85%. Noites repetidas na mesma etapa contam uma vez."
        />
        <Kpi
          label="Antecedência de bloqueio"
          value={recommendation ? `${recommendation.days} dias` : 'A confirmar'}
          detail={
            recommendation
              ? `Solicitar até ${dateLabel(recommendation.deadline)}`
              : 'Sem nota estrutural para o roteiro'
          }
          icon={CalendarClock}
          help="Política de planejamento baseada na pior nota conhecida: 180 dias para nota 1; 90 para 2; 60 para 3; 45 para 4; 30 para 5. Não é prazo confirmado pelo hotel."
        />
      </div>
      <Panel
        title="Etapas que pedem atenção e plano de reserva"
        subtitle="Prioridade estrutural e comprometimento projetado na data de cada noite"
        action={
          <button
            className="button primary"
            disabled={!plans.length}
            onClick={() => setShowContacts(plans)}
          >
            Gerar Lista de Hotéis para Cotação/Reserva
          </button>
        }
      >
        {!plans.length ? (
          <p className="notice">
            {query.success
              ? 'Este roteiro não possui pernoites operacionais cadastrados. Consulte as referências estruturais por cidade abaixo.'
              : 'Corrija os campos da consulta para calcular os pernoites.'}
          </p>
        ) : (
          <>
            <div className="hotel-status-summary" aria-label="Situação dos hotéis na consulta">
              <label>
                Filtrar situação
                <select
                  aria-label="Filtrar situação hoteleira"
                  value={statusFilter}
                  onChange={(event) => setStatusFilter(event.target.value)}
                >
                  <option value="all">Todas as situações</option>
                  {statuses.map((status) => (
                    <option key={status}>{status}</option>
                  ))}
                </select>
              </label>
              {statuses.map((status) => (
                <span key={status}>
                  <strong>
                    {
                      plans.filter(
                        (row) => (row.candidates[0]?.status ?? 'Sem parceiro elegível') === status,
                      ).length
                    }
                  </strong>{' '}
                  {status}
                </span>
              ))}
            </div>
            <DataTable
              label="Plano de reserva por pernoite"
              rows={visiblePlans}
              rowKey={(row) => row.id}
              searchText={(row) =>
                `${row.city} ${row.candidates.map((item) => item.partner.name).join(' ')}`
              }
              columns={[
                {
                  key: 'priority',
                  label: 'Etapa / dia e data',
                  value: (row) => row.priority,
                  render: (row) => (
                    <button className="table-link" onClick={() => setShowContacts([row])}>
                      Dia {row.day} · {row.stageLabel}
                      <small className="block">{dateLabel(row.date)}</small>
                    </button>
                  ),
                },
                {
                  key: 'city',
                  label: 'Cidade (país)',
                  value: (row) => row.city,
                  render: (row) => (
                    <>
                      {row.city}
                      <small className="block">{row.country}</small>
                    </>
                  ),
                },
                {
                  key: 'score',
                  label: 'Índice de capacidade',
                  value: (row) => row.structural?.score ?? null,
                  render: (row) => <CapacityScore capacity={row.structural} />,
                },
                {
                  key: 'hotel',
                  label: 'Hotel para contactar',
                  value: (row) => row.candidates[0]?.partner.name ?? 'Sem parceiro elegível',
                  render: (row) => <HotelName row={row} />,
                },
                {
                  key: 'occupancy',
                  label: 'Ocupação na data',
                  value: (row) => row.candidates[0]?.projectedOccupancy ?? null,
                  render: (row) => <HotelOccupancy row={row} />,
                },
                {
                  key: 'action',
                  label: 'Ação de reserva',
                  value: (row) => row.action,
                  render: (row) => (
                    <>
                      {row.action}
                      {row.fallback && (
                        <p className="hotel-fallback">
                          Fallback Conforto (cidade sem hotel Premium)
                        </p>
                      )}
                    </>
                  ),
                },
              ]}
              onExport={(rows) => exportCsv('t4f-plano-hospedagens-2027.csv', rows.map(planExport))}
            />
          </>
        )}
      </Panel>
      <StructuralCapacityPanel />
      <details className="hotel-contract-details">
        <summary>Conferir contratos e vagas-noite do recorte</summary>
        <label className="checkbox-label my-4">
          <input
            type="checkbox"
            checked={upcoming}
            onChange={(event) => setUpcoming(event.target.checked)}
          />
          Somente utilizações a partir de {dateLabel(data.metadata.referenceDate)}
        </label>
        <p className="panel-note">
          Roteiro e categoria da consulta · período global dos painéis · base relacional 2027 em
          EUR.
        </p>
        <DataTable
          label="Contratos de hospedagem"
          rows={slots}
          rowKey={(row) => row.id}
          columns={[
            {
              key: 'date',
              label: 'Data',
              value: (row) => row.date,
              render: (row) => dateLabel(row.date),
            },
            { key: 'hotel', label: 'Hotel', value: (row) => row.partnerName },
            { key: 'city', label: 'Cidade', value: (row) => row.locality },
            {
              key: 'category',
              label: 'Categoria do hotel',
              value: (row) => displayedCategory(row.partnerCategory ?? row.category),
            },
            { key: 'capacity', label: 'Vagas contratadas', value: (row) => row.capacity },
            { key: 'committed', label: 'Comprometidas', value: (row) => row.committed },
            { key: 'available', label: 'Livres', value: (row) => row.available },
          ]}
        />
      </details>
      {showContacts && query.success && (
        <ContactHotels
          plans={showContacts}
          query={query.data}
          routeName={route?.shortName ?? routeId}
          onClose={() => setShowContacts(null)}
        />
      )}
    </>
  );
}
