import { DataTable, Panel } from './ui';
import { referenceItineraries, summarizeReference } from '../lib/commercial/reference-data';
import {
  commercialMetricSource,
  getCommercialItineraryReference,
} from '../lib/commercial/commercial-itineraries';

const km = new Intl.NumberFormat('pt-BR', { maximumFractionDigits: 3 });

export function ReferenceRoutePanel({ routeId }: { routeId: string }) {
  const route = referenceItineraries.find((entry) => entry.routeId === routeId);
  if (!route) return null;
  const total = summarizeReference(route);
  const commercial = getCommercialItineraryReference(routeId);
  return (
    <Panel
      title="Percurso documental de referência"
      subtitle={`${route.way} · planilha desde ${routeId === 'sjpp' ? 'SJPP' : 'Lisboa'}`}
    >
      <p data-testid="reference-totals">
        {total.stages} etapas de referência · {km.format(total.distanceKm)} km de referência.
      </p>
      <p className="my-3">
        Esta sequência de caminhada não define dias de pacote, chegada, passeios ou transportes. O
        pacote operacional específico permanece pendente. Fonte: {route.source}, aba “
        {route.worksheetName}”. Data de emissão não informada; transcrição recebida no JSON
        documental.
      </p>
      {commercial.walkingStages !== null ? (
        <div className="my-4 space-y-2" data-testid="reference-comparison">
          <p>
            Comercial: {commercial.durationDays} dias, {commercial.walkingStages} etapas e{' '}
            {commercial.distanceKm} km. Fonte: {commercial.source}.{' '}
            {commercialMetricSource.provenance}.
          </p>
          {total.stages !== commercial.walkingStages && (
            <p>
              Aviso documental: planilha com {total.stages} etapas; tabela comercial com{' '}
              {commercial.walkingStages}. Correspondência de pacote pendente.
            </p>
          )}
          {total.distanceKm !== commercial.distanceKm && (
            <p>
              Aviso documental: soma da planilha de {km.format(total.distanceKm)} km; tabela
              comercial de {commercial.distanceKm} km. Valores preservados separadamente.
            </p>
          )}
          <p>A duração comercial não foi atribuída à sequência da planilha.</p>
        </div>
      ) : (
        <p className="my-3">
          Lisboa: preço e métricas do pacote de caminhada não informados na tabela comercial.
          Orçamento comercial indisponível.
        </p>
      )}
      <DataTable
        key={routeId}
        label="Etapas de referência da planilha"
        rows={route.stages}
        rowKey={(stage) => String(stage.sequence)}
        columns={[
          { key: 'order', label: 'Etapa de referência', value: (stage) => stage.sequence },
          { key: 'start', label: 'Início original', value: (stage) => stage.startCityOriginal },
          { key: 'end', label: 'Destino original', value: (stage) => stage.endCityOriginal },
          {
            key: 'distance',
            label: 'Distância (km)',
            value: (stage) => stage.distanceKm,
            render: (stage) => km.format(stage.distanceKm),
          },
          {
            key: 'altimetry',
            label: 'Altimetria original',
            value: (stage) => stage.altimetryOriginal,
          },
          {
            key: 'difficulty',
            label: 'Dificuldade original',
            value: (stage) => stage.difficultyOriginal,
          },
          { key: 'source', label: 'Linha da planilha', value: (stage) => stage.sourceRow },
        ]}
      />
    </Panel>
  );
}
