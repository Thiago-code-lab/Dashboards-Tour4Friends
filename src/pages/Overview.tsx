import {
  ArrowRight,
  BedDouble,
  CircleAlert,
  Lightbulb,
  Ticket,
  Users,
  Route as RouteIcon,
  Download,
} from 'lucide-react';
import { Link } from 'react-router-dom';
import { useAnalysis } from '../app/context';
import { PageHeading, GlobalFilters } from '../components/layout';
import { Badge, Empty, Kpi, Panel, Progress } from '../components/ui';
import { DemandChart } from '../components/charts';
import { dateLabel, number, percent } from '../lib/format';
import { exportCsv } from '../lib/csv';
import { useForecast } from '../hooks/useForecast';
import { RouteMap } from '../components/route-map';
import { CustomerPanorama } from '../components/customer-panorama';

export default function Overview() {
  const { view, insights, filters } = useAnalysis();
  const forecast = useForecast();
  const limited = view.allocations.filter((slot) => slot.shortage > 0 || slot.occupancy > 85);
  const maxTravelers = Math.max(1, ...view.routeStats.map((r) => r.travelers));
  return (
    <>
      <PageHeading
        eyebrow="INTELIGÊNCIA PARA CADA JORNADA"
        title="Visão geral"
        description="Os principais movimentos do negócio. Um caminho mais claro para decidir."
      />
      <GlobalFilters />
      <RouteMap />
      <div className="scope-caption">
        <span>
          <i /> {dateLabel(filters.start)} a {dateLabel(filters.end)}
        </span>
        <span>Visão consolidada · EUR</span>
      </div>
      <div className="kpi-grid">
        <Kpi
          label="Reservas confirmadas"
          value={number(view.confirmed.length)}
          detail={`${view.bookings.length} reservas no período`}
          icon={Ticket}
          help="Reservas com status confirmado, selecionadas pela data da viagem. Uma reserva pode conter vários viajantes."
        />
        <Kpi
          label="Viajantes atendidos"
          value={number(view.servedTravelers)}
          detail={`${view.uniqueCustomers} clientes únicos confirmados`}
          icon={Users}
          help="Participações em viagens concluídas até a data de referência. A mesma pessoa em duas viagens conta como duas participações."
        />
        <Kpi
          label="Saídas organizadas"
          value={number(view.departures.length)}
          detail={`${view.routes.length} roteiros no recorte`}
          icon={RouteIcon}
          help="Saídas com início no período e que atendem aos filtros selecionados."
        />
        <Kpi
          label="Ocupação contratada"
          value={percent(view.occupancy)}
          detail="Vagas-noite comprometidas / contratadas"
          icon={BedDouble}
          tone="green"
          help="Vagas-noite comprometidas divididas pela capacidade contratada nas mesmas datas, etapas e categorias."
        />
      </div>
      <div className="quick-metrics">
        <Link to="/hospedagens" className={limited.length ? 'risk-text' : ''}>
          <CircleAlert size={16} />{' '}
          {limited.length
            ? 'Capacidade limitada no recorte. Consulte as hospedagens antes de confirmar novas reservas.'
            : 'Capacidade contratada sem excedentes ou ocupação acima de 85% no recorte.'}
          <ArrowRight size={14} />
        </Link>
        <button
          className="button small"
          onClick={() =>
            exportCsv('t4f-visao-geral.csv', [
              {
                inicio: filters.start,
                fim: filters.end,
                roteiro: filters.route,
                modalidade: filters.modality,
                categoria: filters.category,
                reservas_confirmadas: view.confirmed.length,
                viajantes_atendidos: view.servedTravelers,
                saidas: view.departures.length,
                ocupacao_percentual: view.occupancy,
              },
            ])
          }
        >
          <Download size={16} /> Exportar indicadores
        </button>
      </div>
      <div className="overview-primary">
        <Panel
          title="Demanda, com o próximo passo à vista"
          subtitle="Histórico de viagens e projeção dos próximos 6 meses"
          action={
            <Link className="text-link" to="/demanda">
              Explorar <ArrowRight size={13} />
            </Link>
          }
        >
          <DemandChart forecast={forecast} />
          <div className="chart-footnote">
            <Badge>{forecast.selected ?? 'Base insuficiente'}</Badge>
            <span>
              {forecast.uncertainty.kind === 'exploratory'
                ? 'Faixa exploratória de erros históricos, sem cobertura garantida.'
                : 'Sem amostra suficiente para uma faixa de erros.'}
            </span>
          </div>
        </Panel>
        <Panel
          title="Insights automáticos"
          subtitle="Dos indicadores para a decisão"
          className="insights-panel"
        >
          <div className="insights-list">
            {insights.map((insight, i) => (
              <article className="insight" key={insight.title}>
                <span className={`insight-number ${insight.tone}`}>
                  {String(i + 1).padStart(2, '0')}
                </span>
                <div>
                  <h3>{insight.title}</h3>
                  <p>{insight.text}</p>
                </div>
              </article>
            ))}
          </div>
          <div className="insight-disclaimer">
            <Lightbulb size={13} /> Gerados por regras sobre os dados filtrados.
          </div>
        </Panel>
      </div>
      <div className="overview-secondary">
        <Panel
          title="Roteiros em destaque"
          subtitle="Viajantes com reserva confirmada"
          action={<CompassIcon />}
        >
          <div className="route-ranking">
            {view.routeStats.filter((r) => r.travelers > 0).length ? (
              view.routeStats
                .filter((r) => r.travelers > 0)
                .slice(0, 5)
                .map((r, i) => (
                  <Link to={`/roteiros?roteiro=${r.id}`} className="ranking-row" key={r.id}>
                    <span className="rank-index">0{i + 1}</span>
                    <div>
                      <div className="ranking-label">
                        <strong>{r.shortName}</strong>
                        <span>
                          {r.travelers} <small>viajantes</small>
                        </span>
                      </div>
                      <Progress value={(r.travelers / maxTravelers) * 100} />
                    </div>
                    <ArrowRight size={14} />
                  </Link>
                ))
            ) : (
              <Empty />
            )}
          </div>
        </Panel>
      </div>
      <CustomerPanorama />
    </>
  );
}
function CompassIcon() {
  return (
    <span className="panel-mini-icon">
      <Users size={17} />
    </span>
  );
}
