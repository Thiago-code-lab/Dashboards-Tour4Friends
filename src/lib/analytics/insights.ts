import type { Analysis } from './metrics';
import { number, percent } from '../format';

export function buildInsights(view: Analysis): {
  title: string;
  text: string;
  tone: 'blue' | 'green' | 'orange';
}[] {
  const first = view.routeStats.find((route) => route.travelers > 0);
  return [
    {
      title: 'Distribuição da demanda',
      text:
        first && view.travelers > 0
          ? `${first.shortName} reúne ${percent((first.travelers / view.travelers) * 100)} dos viajantes confirmados. Compare a distribuição para organizar as próximas saídas.`
          : 'Não há viajantes confirmados neste recorte. Amplie o período ou revise os filtros.',
      tone: 'blue',
    },
    {
      title: 'Planejamento das saídas',
      text: `${number(view.departures.length)} saídas em ${number(view.routes.length)} roteiros no recorte. Confira datas e etapas antes de oferecer uma nova viagem.`,
      tone: 'green',
    },
    {
      title: 'Conversão comercial',
      text: `${percent(view.conversion)} dos ${number(view.leads.length)} contatos do período têm reserva confirmada vinculada. Acompanhe as propostas pendentes.`,
      tone: 'blue',
    },
  ];
}
