import { useMemo } from 'react';
import { useSearchParams } from 'react-router-dom';
import { Compass, MapPin, Route as RouteIcon, Users, Wallet } from 'lucide-react';
import {
  CartesianGrid,
  LabelList,
  Line,
  LineChart,
  Symbols,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from 'recharts';
import { useAnalysis } from '../app/context';
import { PageHeading, GlobalFilters } from '../components/layout';
import { Badge, DataTable, Empty, Kpi, Panel } from '../components/ui';
import { moneyFormatters, monthLabel, number } from '../lib/format';
import { exportCsv } from '../lib/csv';
import { RouteMap } from '../components/route-map';
import { Management } from '../components/management';
import { ChartData } from '../components/chart-data';

const routeColors = ['#708fce', '#7F9A80', '#556e92', '#a4b9d0', '#576d60', '#b5bdd0'];
export default function Routes() {
  const { view, data } = useAnalysis();
  const { money, compactMoney } = moneyFormatters(data.metadata.currency);
  const [params, setParams] = useSearchParams();
  const selected =
    view.routeStats.find((r) => r.id === params.get('roteiro')) ?? view.routeStats[0];
  const timeline = useMemo(() => {
    const demand = new Map<string, number>();
    for (const booking of view.bookingRows) {
      if (booking.status !== 'confirmed') continue;
      const key = `${booking.routeId}:${booking.travelDate.slice(0, 7)}`;
      demand.set(key, (demand.get(key) ?? 0) + booking.travelers);
    }
    return view.monthly.slice(-12).map(({ month }) => ({
      month,
      ...Object.fromEntries(
        view.routeStats.map((route) => [route.id, demand.get(`${route.id}:${month}`) ?? 0]),
      ),
    }));
  }, [view]);
  return (
    <>
      <PageHeading
        eyebrow="UM PORTFÓLIO, DIFERENTES CAMINHOS"
        title="Roteiros"
        description="Compare demanda, saídas e capacidade para planejar as próximas viagens."
      />
      <GlobalFilters />
      <RouteMap />
      <Management resource="departures" />
      <div className="kpi-grid">
        <Kpi
          label="Roteiros no recorte"
          value={number(view.routes.length)}
          detail="Catálogo demonstrativo"
          icon={Compass}
          help="Roteiros que atendem aos filtros de roteiro e modalidade; não indica disponibilidade comercial atual."
        />
        <Kpi
          label="Saídas organizadas"
          value={number(view.departures.length)}
          detail="Históricas e futuras simuladas"
          icon={RouteIcon}
          help="Saídas por data de início no período selecionado."
        />
        <Kpi
          label="Viajantes confirmados"
          value={number(view.travelers)}
          detail="Participações em viagens"
          icon={Users}
          help="Número de participantes de reservas confirmadas, incluindo saídas futuras no recorte."
        />
        <Kpi
          label="Receita contratada"
          value={compactMoney(view.totalRevenue)}
          detail="Reservas confirmadas"
          icon={Wallet}
          help="Valor das reservas confirmadas contado uma única vez, independentemente de participantes."
        />
      </div>
      <Panel
        title="Desempenho do portfólio"
        subtitle="Selecione um roteiro para conferir o percurso e os resultados"
      >
        <DataTable
          rows={view.routeStats}
          rowKey={(r) => r.id}
          label="Roteiros"
          columns={[
            {
              key: 'name',
              label: 'Roteiro',
              value: (r) => r.name,
              render: (r) => (
                <button className="table-link" onClick={() => setParams({ roteiro: r.id })}>
                  {r.name}
                </button>
              ),
            },
            { key: 'departures', label: 'Saídas', value: (r) => r.departures },
            { key: 'travelers', label: 'Viajantes', value: (r) => r.travelers },
            {
              key: 'revenue',
              label: 'Receita contratada',
              value: (r) => r.revenue,
              render: (r) => money(r.revenue),
            },
            { key: 'cost', label: 'Custo', value: (r) => r.cost, render: (r) => money(r.cost) },
          ]}
          onExport={(rows) => exportCsv('t4f-roteiros.csv', rows)}
        />
      </Panel>
      <div>
        <Panel
          title="Demanda por roteiro ao longo do tempo"
          subtitle="Viajantes confirmados · últimos 12 meses históricos"
        >
          <div className="chart">
            <ResponsiveContainer width="100%" height="100%">
              <LineChart data={timeline} margin={{ top: 25, left: -20, right: 135 }}>
                <CartesianGrid stroke="#e9edf2" vertical={false} />
                <XAxis
                  dataKey="month"
                  tickFormatter={monthLabel}
                  tick={{ fontSize: 12 }}
                  axisLine={false}
                  tickLine={false}
                />
                <YAxis
                  allowDecimals={false}
                  tick={{ fontSize: 12 }}
                  axisLine={false}
                  tickLine={false}
                />
                <Tooltip labelFormatter={(v) => monthLabel(String(v))} />
                {view.routeStats.map((r, i) => (
                  <Line
                    key={r.id}
                    dataKey={r.id}
                    name={r.shortName}
                    stroke={routeColors[i % 6]}
                    strokeDasharray={['', '10 5', '2 5', '12 4 2 4', '6 4', '2 4', '14 7'][i % 7]}
                    dot={({ cx, cy }) => (
                      <Symbols
                        key={`${r.id}-${cx}`}
                        cx={cx}
                        cy={cy}
                        type={(['circle', 'square', 'triangle', 'diamond'] as const)[i % 4]}
                        size={32}
                        fill={routeColors[i % 6]}
                        stroke="#fff"
                      />
                    )}
                    strokeWidth={2}
                    isAnimationActive={false}
                  >
                    <LabelList
                      dataKey={(point: { month: string }) =>
                        point.month === timeline.at(-1)?.month ? r.shortName : ''
                      }
                      position="right"
                      fontSize={12}
                    />
                  </Line>
                ))}
              </LineChart>
            </ResponsiveContainer>
          </div>
          <ChartData
            title="Viajantes por roteiro e mês"
            columns={['Mês', ...view.routeStats.map((route) => route.shortName)]}
            rows={timeline.map((point) => [
              monthLabel(point.month),
              ...view.routeStats.map((route) =>
                number((point as Record<string, string | number>)[route.id] as number),
              ),
            ])}
          />
        </Panel>
      </div>
      <Panel
        title="Um olhar sobre o roteiro"
        subtitle="Percurso ilustrativo, sem oferta ou saída comercial confirmada"
        action={
          <select
            aria-label="Detalhar roteiro"
            value={selected?.id ?? ''}
            onChange={(e) => setParams({ roteiro: e.target.value })}
          >
            {view.routeStats.map((r) => (
              <option key={r.id} value={r.id}>
                {r.name}
              </option>
            ))}
          </select>
        }
      >
        {selected ? (
          <div className="route-detail">
            <div className="route-detail-heading">
              <span className="route-emblem">
                <MapPin size={30} />
              </span>
              <div>
                <h3>{selected.name}</h3>
                <p>
                  {selected.country} · {selected.days ?? 'Duração pendente'}
                  {selected.days ? ' dias' : ''} · {selected.modality}
                  {(selected.distanceKm ?? 0) > 0
                    ? ` · ${selected.distanceKm} km ilustrativos`
                    : ''}
                </p>
              </div>
              <Badge tone="blue">Catálogo acadêmico</Badge>
            </div>
            <ol className="route-stages">
              {selected.stages.map((stage, i) => (
                <li key={stage}>
                  <span>{i + 1}</span>
                  <strong>{stage}</strong>
                </li>
              ))}
            </ol>
            <div className="detail-metrics">
              <span>
                Receita <strong>{money(selected.revenue)}</strong>
              </span>
              <span>
                Custo <strong>{money(selected.cost)}</strong>
              </span>
              <span>
                Cancelamentos <strong>{selected.cancellations}</strong>
              </span>
            </div>
            <div className="composition-row">
              {['Premium', 'Conforto', 'Alternativa'].map((c) => (
                <div key={c}>
                  <strong>{c === 'Alternativa' ? 'Economica' : c}</strong>
                  <span>
                    {
                      view.bookingRows.filter((b) => b.routeId === selected.id && b.category === c)
                        .length
                    }{' '}
                    reservas
                  </span>
                </div>
              ))}
            </div>
          </div>
        ) : (
          <Empty />
        )}
      </Panel>
    </>
  );
}
