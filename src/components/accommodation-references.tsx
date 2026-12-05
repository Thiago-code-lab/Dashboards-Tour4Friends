import { useMemo, useState } from 'react';
import { DataTable, Empty, Panel } from './ui';
import { commercialCategories } from '../lib/commercial/accommodation-schema';
import {
  accommodationOptions,
  type AccommodationOption,
} from '../lib/commercial/accommodation-matching';
import { documentaryImport } from '../lib/commercial/documentary-source';

type CategoryFilter = 'Todas' | (typeof commercialCategories)[number];

function AccommodationTable({
  rows,
  filterKey,
}: {
  rows: AccommodationOption[];
  filterKey: string;
}) {
  return (
    <DataTable
      key={filterKey}
      label="Sugestões documentais de hospedagem"
      rows={rows}
      rowKey={(option) => option.reference.id}
      columns={[
        { key: 'order', label: 'Etapa na consulta', value: (option) => option.stageNumber },
        { key: 'city', label: 'Cidade de destino', value: (option) => option.reference.city },
        {
          key: 'name',
          label: 'Nome e status na planilha',
          value: (option) => option.reference.name,
          render: (option) => (
            <>
              <span>{option.reference.name}</span>
              <span className="mt-1 block text-xs text-slate-600">{option.reference.status}</span>
            </>
          ),
        },
        {
          key: 'sourceCategory',
          label: 'Categoria de origem',
          value: (option) => option.reference.sourceCategory,
        },
        {
          key: 'category',
          label: 'Categoria comercial proposta',
          value: (option) => option.reference.category,
        },
        {
          key: 'stage',
          label: 'Etapa na planilha de origem',
          value: (option) => option.reference.stage,
        },
        {
          key: 'document',
          label: 'Documento de origem',
          value: (option) => option.reference.sourceDocument,
        },
        {
          key: 'row',
          label: 'Aba e linha de origem',
          value: (option) =>
            `${option.reference.worksheetName} · linha ${option.reference.sourceRow}`,
        },
      ]}
    />
  );
}

export function AccommodationReferencesPanel({ routeId }: { routeId: string }) {
  const [category, setCategory] = useState<CategoryFilter>('Todas');
  const [stage, setStage] = useState('Todas');
  const options = useMemo(() => accommodationOptions(routeId), [routeId]);
  const stages = useMemo(
    () => [...new Map(options.map((option) => [option.stageNumber, option.reference.city]))],
    [options],
  );
  const rows = useMemo(
    () =>
      options.filter(
        (option) =>
          (category === 'Todas' || option.reference.category === category) &&
          (stage === 'Todas' || option.stageNumber === Number(stage)),
      ),
    [options, category, stage],
  );
  return (
    <Panel
      title="Hospedagens de referência"
      subtitle="Sugestões documentais por etapa; categorias propostas aguardam validação do grupo."
    >
      <p className="mb-3">
        Os nomes e as categorias de origem foram preservados. A correspondência proposta para
        Econômico, inclusive “Alternativa/Suíte”, exige revisão do grupo. Sugestões não comprovam
        parceria, contratação ou disponibilidade.
      </p>
      <p className="mb-3">
        Fonte de importação: {documentaryImport.filename}. Data de emissão das planilhas não
        informada; importação em {documentaryImport.importedAt.split('-').reverse().join('/')}.
      </p>
      {(routeId === 'astorga' || routeId === 'sarria') && (
        <p className="mb-3" data-testid="accommodation-matching">
          {stages.length} {stages.length === 1 ? 'etapa operacional' : 'etapas operacionais'} com
          correspondência documental na planilha de SJPP. Início, destino e distância devem
          coincidir; apenas acentos, caixa e espaços externos são normalizados. Demais grafias e
          trechos ficam pendentes de validação. A numeração e o documento de origem são mantidos.
        </p>
      )}
      {!options.length ? (
        <Empty message="Sem sugestões vinculadas a este roteiro. Lisboa–Santiago não foi associada aos pacotes Porto Central/Costa ou Tui/Valença. Consulte as sequências de referência selecionando SJPP ou Lisboa; o roteiro específico de Tui/Valença permanece pendente." />
      ) : (
        <>
          <div className="my-4 grid gap-4 sm:grid-cols-2">
            <label>
              Categoria das sugestões
              <select
                aria-label="Categoria das sugestões"
                className="w-full"
                value={category}
                onChange={(event) => setCategory(event.target.value as CategoryFilter)}
              >
                <option>Todas</option>
                {commercialCategories.map((value) => (
                  <option key={value}>{value}</option>
                ))}
              </select>
            </label>
            <label>
              Etapa das sugestões
              <select
                aria-label="Etapa das sugestões"
                className="w-full"
                value={stage}
                onChange={(event) => setStage(event.target.value)}
              >
                <option>Todas</option>
                {stages.map(([number, city]) => (
                  <option key={number} value={number}>
                    {number} · {city}
                  </option>
                ))}
              </select>
            </label>
          </div>
          <p className="mb-3" data-testid="accommodation-count">
            {rows.length} {rows.length === 1 ? 'sugestão' : 'sugestões'} nesta consulta; preços e
            vagas não informados.
          </p>
          <AccommodationTable rows={rows} filterKey={`${routeId}-${category}-${stage}`} />
        </>
      )}
    </Panel>
  );
}
