import { useState } from 'react';
import { CalendarRange, ChartNoAxesCombined, Target, TrendingUp } from 'lucide-react';
import { useAnalysis } from '../app/context';
import { GlobalFilters, PageHeading } from '../components/layout';
import { Kpi, Panel } from '../components/ui';
import { DemandChart } from '../components/charts';
import { number, sum, monthLabel } from '../lib/format';
import { useForecast } from '../hooks/useForecast';
import { useIntelligence } from '../hooks/useIntelligence';
import { ForecastValidation } from '../components/forecast-validation';
import { AnalyticsLab } from '../components/analytics-lab';
import { CapacitySimulator } from '../components/capacity-simulator';
import { DemandBreakdown } from '../components/demand-breakdown';

export default function Demand() {
  const { filters, view } = useAnalysis();
  const [horizon, setHorizon] = useState(6);
  const [scenario, setScenario] = useState(0);
  const forecast = useForecast(horizon);
  const analysis = useIntelligence(forecast);
  const selectedMetrics = forecast.metrics.find((model) => model.modelId === forecast.selectedId);
  const total = sum(forecast.predictions, (point) => point.predicted * (1 + scenario / 100));
  const historicalTravelers = sum(forecast.history, (point) => point.travelers);
  const indicativeTotal = forecast.sample > 0 ? historicalTravelers / forecast.sample * horizon : null;
  const displayedDemand = forecast.selected ? total : indicativeTotal;
  return (
    <div className="demand-page">
      <PageHeading
        eyebrow="PLANEJAR COM ANTECEDÊNCIA"
        title="Demanda e previsões"
        description="Entenda a procura, acompanhe as reservas e prepare as próximas saídas."
      />
      <GlobalFilters />
      <div className="kpi-grid">
        <Kpi
          label="Viajantes no histórico"
          value={number(historicalTravelers)}
          detail={`${forecast.sample} meses completos`}
          icon={ChartNoAxesCombined}
          help="Somente meses completos no corte histórico; meses sem movimento são zero. Reservas futuras não entram no treinamento."
        />
        <Kpi
          label={forecast.selected ? 'Demanda projetada' : 'Estimativa de demanda'}
          value={displayedDemand === null ? '—' : number(Math.round(displayedDemand))}
          detail={forecast.selected ? `Viajantes · próximos ${horizon} meses` :
            indicativeTotal === null ? 'Sem histórico para estimar' : `Indicativa · próximos ${horizon} meses`}
          icon={TrendingUp}
          help={forecast.selected ? 'Valores esperados fracionários são preservados nos cálculos. Uma previsão não representa reserva confirmada.' :
            'Referência indicativa: média mensal dos meses completos filtrados, incluindo zeros, multiplicada pelo horizonte. Não possui validação estatística e não altera a previsão nem o planejamento de capacidade.'}
        />
        <Kpi
          label={selectedMetrics ? 'MAE do modelo' : 'Reservas confirmadas'}
          value={number(selectedMetrics?.mae ?? view.confirmed.length)}
          detail={selectedMetrics ? 'Teste final · viajantes / mês' : 'No período selecionado'}
          icon={Target}
          help={selectedMetrics ? 'Erro absoluto nos seis meses finais, excluídos da seleção por rolling-origin.' : 'Reservas confirmadas que atendem a todos os filtros. Não representa demanda projetada.'}
        />
        <Kpi
          label={forecast.selected ? 'Meses projetados' : 'Histórico disponível'}
          value={number(forecast.selected ? forecast.predictions.length : forecast.sample)}
          detail={
            forecast.predictions[0]
              ? `A partir de ${monthLabel(forecast.predictions[0].month)}`
              : 'Meses completos para análise'
          }
          icon={CalendarRange}
          help="Projeção após o último mês completo filtrado. Acima de seis meses não há faixa de erros estimada."
        />
      </div>
      <DemandBreakdown />
      <Panel
        title="A próxima jornada começa nos dados"
        className="demand-timeline-panel"
        subtitle={forecast.predictions.length
          ? 'Histórico azul · previsão cinza · faixa exploratória suave'
          : 'Histórico observado · projeção indisponível neste recorte'}
        action={
          <label className="inline-select">
            Horizonte
            <select
              aria-label="Horizonte da previsão"
              value={horizon}
              onChange={(event) => setHorizon(Number(event.target.value))}
            >
              {[1, 3, 6, 12].map((value) => (
                <option key={value} value={value}>
                  {value} meses
                </option>
              ))}
            </select>
          </label>
        }
      >
        <DemandChart forecast={forecast} scenario={scenario} full />
        {!forecast.selected && <p className="notice" role="status">
          {forecast.sample} meses completos disponíveis. A previsão exige pelo menos 6 meses e
          3 meses com viajantes. Os gráficos descritivos e as saídas cadastradas continuam disponíveis.
        </p>}
        <details className="demand-data-details"><summary>Entender a previsão e seus limites</summary>
        <p className="panel-note">
          {forecast.uncertainty.kind === 'exploratory' && scenario === 0
            ? forecast.uncertainty.description
            : scenario !== 0
              ? 'Cenário de sensibilidade: ajuste percentual aplicado à previsão, sem novo treino ou faixa probabilística.'
              : 'Amostra insuficiente para estimar faixas a partir de erros fora da amostra.'}
        </p>
        <p className="panel-note">
          {forecast.uncertainty.coverage
            ? `No teste final, ${forecast.uncertainty.coverage.hits}/${forecast.uncertainty.coverage.count} valores ficaram nas faixas estimadas somente na validação. Seis meses não validam cobertura futura.`
            : 'Sem cobertura fora da calibração mensurável neste recorte.'}{' '}
          {filters.route !== 'all'
            ? 'Modelo específico deste roteiro; séries esparsas podem usar fallback. A soma de previsões independentes não é reconciliada ao total.'
            : 'O modelo agregado é ajustado diretamente à série total.'}
        </p>
        {forecast.uncertainty.bands.length > 0 && <details className="analysis-details">
          <summary>Erros disponíveis por passo de previsão</summary>
          <ul>
            {forecast.uncertainty.bands.map((band) => (
              <li key={band.lead}>
                Passo {band.lead}: {band.sample} erros ·{' '}
                {band.lowerError === null
                  ? 'sem faixa: mínimo de oito'
                  : `quantis dos resíduos ${number(band.lowerError)} a ${number(band.upperError)}`}
              </li>
            ))}
          </ul>
        </details>}
        </details>
        <p className="snapshot-id" data-testid="analytics-fingerprint">
          Versão analítica {forecast.metadata.model_version} · snapshot{' '}
          {forecast.metadata.fingerprint}
        </p>
      </Panel>
      <ForecastValidation forecast={forecast} />
      <CapacitySimulator forecast={forecast} scenario={scenario} setScenario={setScenario} />
      <AnalyticsLab analysis={analysis} />
    </div>
  );
}
