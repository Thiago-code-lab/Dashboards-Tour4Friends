import { useMemo } from 'react';
import { useAnalysis } from '../app/context';
import { SimpleBarChart } from './charts';
import { Panel } from './ui';

/** Descriptive views use the complete filtered cohort, independently of model eligibility. */
export function DemandBreakdown() {
  const { view } = useAnalysis();
  const routes = useMemo(() => view.routeStats
    .filter((route) => route.travelers > 0)
    .map((route) => ({ name: route.shortName, value: route.travelers }))
    .sort((a, b) => b.value - a.value), [view.routeStats]);
  const statuses = useMemo(() => {
    const counts = { confirmed: 0, pending: 0, cancelled: 0 };
    for (const booking of view.bookings) counts[booking.status]++;
    return view.bookings.length ? [
      { name: 'Confirmadas', value: counts.confirmed },
      { name: 'Pendentes', value: counts.pending },
      { name: 'Canceladas', value: counts.cancelled },
    ] : [];
  }, [view.bookings]);
  return <div className="two-column" data-testid="demand-breakdown">
    <Panel title="Demanda confirmada por roteiro"
      subtitle="Viajantes nas reservas confirmadas do período, incluindo saídas futuras cadastradas">
      <SimpleBarChart rows={routes} valueLabel="Viajantes confirmados por roteiro" horizontal />
    </Panel>
    <Panel title="Reservas por situação"
      subtitle="Reservas cadastradas no recorte atual; os valores não são previsões">
      <SimpleBarChart rows={statuses} valueLabel="Reservas por situação" />
    </Panel>
  </div>;
}
