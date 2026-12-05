import { useMemo } from 'react';
import { useAnalysis } from '../app/context';
import { customerPanorama } from '../lib/relational/analytics';
import { percent } from '../lib/format';
import { Panel } from './ui';
import { SimpleBarChart } from './charts';

export function CustomerPanorama() {
  const { data, view } = useAnalysis();
  const panorama = useMemo(() => customerPanorama(data,view),[data,view]);
  return <Panel title="Panorama de clientes e preferências" subtitle="Clientes e participações com reserva confirmada que atendem a todos os filtros">
    <dl className="client-summary">
      <div><dt>Clientes únicos no recorte</dt><dd>{panorama.count}</dd></div>
      <div><dt>Participações em viagens</dt><dd>{view.travelers}</dd></div>
      {panorama.sexes.map((row) => <div key={row.name}><dt>{row.name}</dt><dd>{percent(panorama.count ? row.value/panorama.count*100 : null)} <small>({row.value} clientes)</small></dd></div>)}
    </dl>
    <div className="two-column">
      <section><h3>Faixa etária · clientes únicos</h3><SimpleBarChart rows={panorama.ages} valueLabel="Clientes por faixa etária" /></section>
      <section><h3>Origem · clientes únicos</h3><SimpleBarChart rows={panorama.origins} valueLabel="Clientes por cidade e UF" /></section>
      <section><h3>Modalidade de companhia · participações</h3><SimpleBarChart rows={panorama.travelKinds} valueLabel="Participações por companhia" /></section>
      <section><h3>Tipo de quarto · participações</h3><SimpleBarChart rows={panorama.rooms} valueLabel="Participações por quarto" /></section>
      <section><h3>Categoria contratada · participações</h3><SimpleBarChart rows={panorama.categories} valueLabel="Participações por categoria" /></section>
    </div>
    <p className="panel-note">Sexo, idade e origem contam cada cliente uma vez. Companhia, quarto e categoria contam participações: a mesma pessoa pode aparecer em viagens diferentes. Preferência observada nas reservas, sem inferir uma preferência declarada.</p>
  </Panel>;
}
