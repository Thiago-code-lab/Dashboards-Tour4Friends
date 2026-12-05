import { useMemo } from 'react';
import { useAnalysis } from '../app/context';
import { customerRows } from '../lib/relational/analytics';
import { hotelCategoryLabel, relationalScope } from '../lib/relational/scope';
import { mean, moneyFormatters, number, percent } from '../lib/format';
import { Badge, DataTable, Panel } from './ui';

export function CustomerCrossAnalysis() {
  const { data, view, filters } = useAnalysis();
  const { money } = moneyFormatters(data.metadata.currency);

  const rows = useMemo(() => customerRows(data, filters), [data, filters]);
  const scope = useMemo(() => relationalScope(data, filters), [data, filters]);
  const customerMap = useMemo(() => new Map(data.customers.map((c) => [c.id, c])), [data.customers]);
  const departureMap = useMemo(() => new Map(data.departures.map((d) => [d.id, d])), [data.departures]);
  const routeMap = useMemo(() => new Map(data.routes.map((r) => [r.id, r])), [data.routes]);

  // Cruzamento 1: Perfil do Cliente (Faixa Etária + Sexo) × Categoria de Hotel
  const profileByCategory = useMemo(() => {
    const map = new Map<
      string,
      { profile: string; Premium: number; Conforto: number; Economica: number; total: number }
    >();
    const rowById = new Map(rows.map((r) => [r.id, r]));
    for (const booking of scope.bookings) {
      if (booking.status === 'cancelled') continue;
      const cat = hotelCategoryLabel(booking.category) as 'Premium' | 'Conforto' | 'Economica';
      for (const id of scope.travelerIds(booking)) {
        const customer = rowById.get(id);
        const sexLabel = customer?.sex === 'F' ? 'Feminino' : customer?.sex === 'M' ? 'Masculino' : 'N/I';
        const profile = `${customer?.ageBand ?? 'Não informado'} · ${sexLabel}`;
        const entry = map.get(profile) ?? { profile, Premium: 0, Conforto: 0, Economica: 0, total: 0 };
        if (cat === 'Premium' || cat === 'Conforto' || cat === 'Economica') entry[cat] += 1;
        entry.total += 1;
        map.set(profile, entry);
      }
    }
    return [...map.values()].sort((a, b) => b.total - a.total);
  }, [rows, scope]);

  // Cruzamento 2: Roteiro × Ocupação Hoteleira × Nota de Hospedagem
  const routeHospitality = useMemo(() => {
    const feedbackByBooking = Map.groupBy(data.feedback, (f) => f.bookingId);
    return view.routeStats.map((stat) => {
      const bookings = view.confirmed.filter(
        (b) => departureMap.get(b.departureId)?.routeId === stat.id,
      );
      const scores = bookings.flatMap((b) =>
        (feedbackByBooking.get(b.id) ?? [])
          .filter((f) => !f.customerId || scope.travelerIds(b).includes(f.customerId))
          .map((f) => f.accommodation),
      );
      return {
        id: stat.id,
        name: stat.shortName,
        travelers: stat.travelers,
        occupancy: stat.occupancy,
        avgAccommodation: mean(scores),
        reviews: scores.length,
      };
    });
  }, [data.feedback, departureMap, view.confirmed, view.routeStats, scope]);

  // Cruzamento 3: Origem dos Clientes (UF/Cidade) × Roteiro Preferido
  const originByRoute = useMemo(() => {
    const map = new Map<string, { origin: string; total: number; routes: Map<string, number> }>();
    for (const booking of scope.bookings) {
      if (booking.status === 'cancelled') continue;
      const dep = departureMap.get(booking.departureId);
      const routeName = dep ? (routeMap.get(dep.routeId)?.shortName ?? dep.routeId) : '—';
      for (const id of scope.travelerIds(booking)) {
        const customer = customerMap.get(id);
        const origin = customer?.city
          ? `${customer.city}${customer.state ? `/${customer.state}` : ''}`
          : customer?.state ?? 'Não informada';
        const entry = map.get(origin) ?? { origin, total: 0, routes: new Map() };
        entry.total += 1;
        entry.routes.set(routeName, (entry.routes.get(routeName) ?? 0) + 1);
        map.set(origin, entry);
      }
    }
    return [...map.values()]
      .map((entry) => {
        const sortedRoutes = [...entry.routes.entries()].sort((a, b) => b[1] - a[1]);
        return {
          origin: entry.origin,
          total: entry.total,
          topRoute: sortedRoutes[0] ? `${sortedRoutes[0][0]} (${sortedRoutes[0][1]})` : '—',
          allRoutes: sortedRoutes.map(([name, count]) => `${name}: ${count}`).join(' · '),
        };
      })
      .sort((a, b) => b.total - a.total);
  }, [customerMap, departureMap, routeMap, scope]);

  return (
    <div className="space-y-6">
      <Panel
        title="Base de clientes importada"
        subtitle={`${rows.length} clientes no recorte · cruzamento com reservas, pagamentos e avaliações pós-viagem`}
      >
        <DataTable
          rows={rows}
          rowKey={(r) => r.id}
          label="Clientes"
          searchText={(r) => `${r.id} ${r.label} ${r.city ?? ''} ${r.state ?? ''}`}
          columns={[
            {
              key: 'customer',
              label: 'Cliente',
              value: (r) => r.label,
              render: (r) => (
                <div>
                  <strong>{r.label}</strong>
                  <div className="text-xs text-slate-500">{r.id}</div>
                </div>
              ),
            },
            {
              key: 'origin',
              label: 'Origem (Cidade/UF)',
              value: (r) => `${r.city ?? '—'}${r.state ? `/${r.state}` : ''}`,
            },
            {
              key: 'demo',
              label: 'Idade / Sexo',
              value: (r) => r.age ?? null,
              render: (r) => `${r.age ?? '—'} anos · ${r.sex ?? '—'}`,
            },
            {
              key: 'kind',
              label: 'Modalidade',
              value: (r) => (r.travelKinds.length ? r.travelKinds.join(', ') : '—'),
            },
            {
              key: 'routes',
              label: 'Roteiro(s)',
              value: (r) => (r.routes.length ? r.routes.join(', ') : 'Sem viagem no recorte'),
            },
            {
              key: 'category',
              label: 'Categoria / Quarto',
              value: (r) => (r.categories.length ? r.categories.join(', ') : '—'),
              render: (r) =>
                r.categories.length ? (
                  <span>
                    <Badge>{r.categories.join(', ')}</Badge>{' '}
                    <span className="text-xs text-slate-600">{r.roomTypes.join(', ')}</span>
                  </span>
                ) : (
                  '—'
                ),
            },
            {
              key: 'financial',
              label: 'Pago / Pendente (EUR)',
              value: (r) => r.paid,
              render: (r) =>
                r.paid == null ? '—' : `${money(r.paid)} / ${money(r.pending ?? 0)}`,
            },
            {
              key: 'ratings',
              label: 'Avaliação (Geral / Atend. / Hosp. / Log.)',
              value: (r) => r.overall,
              render: (r) =>
                r.overall == null
                  ? 'Sem avaliação'
                  : `${r.overall.toFixed(1)} · ${r.service?.toFixed(1) ?? '—'} · ${r.accommodation?.toFixed(1) ?? '—'} · ${r.logistics?.toFixed(1) ?? '—'}`,
            },
          ]}
        />
      </Panel>

      <div className="two-column">
        <Panel
          title="Perfil do cliente × categoria de hotel"
          subtitle="Participações por faixa etária, sexo e categoria contratada"
        >
          <DataTable
            rows={profileByCategory}
            rowKey={(r) => r.profile}
            label="Perfis"
            columns={[
              {
                key: 'profile',
                label: 'Faixa etária · Sexo',
                value: (r) => r.profile,
                render: (r) => <strong>{r.profile}</strong>,
              },
              { key: 'premium', label: 'Premium', align: 'right', value: (r) => r.Premium, render: (r) => number(r.Premium) },
              { key: 'conforto', label: 'Conforto', align: 'right', value: (r) => r.Conforto, render: (r) => number(r.Conforto) },
              { key: 'economica', label: 'Economica', align: 'right', value: (r) => r.Economica, render: (r) => number(r.Economica) },
              {
                key: 'total',
                label: 'Total',
                align: 'right',
                value: (r) => r.total,
                render: (r) => <strong>{number(r.total)}</strong>,
              },
            ]}
          />
        </Panel>

        <Panel
          title="Roteiro × ocupação × nota de hospedagem"
          subtitle="Avaliação pós-viagem dos clientes cruzada com ocupação hoteleira"
        >
          <DataTable
            rows={routeHospitality}
            rowKey={(r) => r.id}
            label="Roteiros"
            columns={[
              {
                key: 'name',
                label: 'Roteiro',
                value: (r) => r.name,
                render: (r) => <strong>{r.name}</strong>,
              },
              { key: 'travelers', label: 'Viajantes', align: 'right', value: (r) => r.travelers, render: (r) => number(r.travelers) },
              { key: 'occupancy', label: 'Ocupação', align: 'right', value: (r) => r.occupancy, render: (r) => percent(r.occupancy) },
              {
                key: 'score',
                label: 'Nota Hosp. (0–10)',
                align: 'right',
                value: (r) => r.avgAccommodation,
                render: (r) =>
                  r.avgAccommodation != null ? `${r.avgAccommodation.toFixed(1)} (${r.reviews})` : '—',
              },
            ]}
          />
        </Panel>
      </div>

      <Panel
        title="Origem dos clientes (UF/Cidade) × roteiro preferido"
        subtitle="Distribuição geográfica dos viajantes brasileiros por roteiro contratado"
      >
        <DataTable
          rows={originByRoute}
          rowKey={(r) => r.origin}
          label="Origens"
          columns={[
            {
              key: 'origin',
              label: 'Origem (Cidade/UF)',
              value: (r) => r.origin,
              render: (r) => <strong>{r.origin}</strong>,
            },
            { key: 'total', label: 'Participações', align: 'right', value: (r) => r.total, render: (r) => number(r.total) },
            { key: 'topRoute', label: 'Roteiro mais contratado', value: (r) => r.topRoute },
            { key: 'allRoutes', label: 'Detalhamento por roteiro', value: (r) => r.allRoutes },
          ]}
        />
      </Panel>
    </div>
  );
}
