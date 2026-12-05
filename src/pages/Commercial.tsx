import { useMemo, useState } from 'react';
import { useAnalysis } from '../app/context';
import { customerQuote, relationalUnitPrice, commercialRouteByRelational, commercialCategoryByRelational } from '../lib/commercial/relational';
import { downloadQuotePdf } from '../lib/commercial/quote-pdf';
import { PageHeading } from '../components/layout';
import { DataTable, Panel } from '../components/ui';
import { OperationalRoutePanel } from '../components/operational-route';
import { ReferenceRoutePanel } from '../components/reference-route';
import { AccommodationReferencesPanel } from '../components/accommodation-references';
import { exportCsv } from '../lib/csv';
import {
  commercialCategories,
  commercialRoutes,
  commercialSource,
} from '../lib/commercial/catalog';
import {
  calculateQuote,
  euro,
  type ManualLodgingCost,
  type QuoteSelection,
} from '../lib/commercial/quote';

function CostEditor({
  costs,
  onChange,
}: {
  costs: ManualLodgingCost[];
  onChange: (costs: ManualLodgingCost[]) => void;
}) {
  const update = (id: string, field: keyof ManualLodgingCost, value: string) =>
    onChange(costs.map((cost) => (cost.id === id ? { ...cost, [field]: value } : cost)));
  return (
    <div className="space-y-4">
      {costs.map((cost, index) => (
        <fieldset key={cost.id} className="rounded-lg border border-slate-200 p-4">
          <legend>Hospedagem {index + 1}</legend>
          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
            <label>
              Cidade
              <input
                className="w-full"
                maxLength={120}
                aria-label={`Cidade ${index + 1}`}
                value={cost.city}
                onChange={(e) => update(cost.id, 'city', e.target.value)}
              />
            </label>
            <label>
              Etapa
              <input
                className="w-full"
                maxLength={120}
                aria-label={`Etapa ${index + 1}`}
                value={cost.stage}
                onChange={(e) => update(cost.id, 'stage', e.target.value)}
              />
            </label>
            <label>
              Custo total (EUR)
              <input
                className="w-full"
                inputMode="decimal"
                placeholder="0,00"
                maxLength={11}
                aria-label={`Custo EUR ${index + 1}`}
                value={cost.amount}
                onChange={(e) => update(cost.id, 'amount', e.target.value)}
              />
            </label>
            <button
              type="button"
              className="button self-end"
              aria-label={`Remover hospedagem ${index + 1}`}
              onClick={() => onChange(costs.filter((entry) => entry.id !== cost.id))}
            >
              Remover
            </button>
          </div>
        </fieldset>
      ))}
      <button
        type="button"
        className="button"
        disabled={costs.length >= 200}
        onClick={() =>
          onChange([...costs, { id: crypto.randomUUID(), city: '', stage: '', amount: '' }])
        }
      >
        Adicionar hospedagem
      </button>
    </div>
  );
}

function Catalog() {
  const { data } = useAnalysis();
  const rows = (data.prices ?? []).map((price) => ({ ...price,
    name: data.routes.find((route) => route.id === price.routeId)?.shortName ?? price.routeId }));
  return <Panel title="Tabela comercial da base relacional 2027" subtitle="Preços por pessoa · EUR · valores fornecidos na base">
    <DataTable label="Preços comerciais 2027" rows={rows}
      rowKey={(row) => `${row.routeId}-${row.category}-${row.occupancy}`}
      columns={[
        { key: 'route', label: 'Roteiro', value: (row) => row.name },
        { key: 'category', label: 'Categoria', value: (row) => commercialCategoryByRelational[row.category] },
        { key: 'occupancy', label: 'Ocupação', value: (row) => row.occupancy === 'duplo' ? 'Dupla' : 'Individual' },
        { key: 'price', label: 'Por pessoa', value: (row) => row.unitCents, render: (row) => euro(row.unitCents) },
      ]} />
    <p>Alta temporada: maio, junho, setembro e outubro de 2027. Lisboa e Econômico não têm tarifas cadastradas.
      Premium, Conforto e Alternativa correspondem a Superior, Standard e Econômico.</p>
  </Panel>;
}

function QuoteForm() {
  const { data } = useAnalysis();
  const [clientQuery, setClientQuery] = useState('');
  const [customerId, setCustomerId] = useState('');
  const [pdfError, setPdfError] = useState('');
  const [exporting, setExporting] = useState(false);
  const clientOptions = useMemo(() => new Map(data.customers.map((customer) =>
    [`${customer.label} · ${customer.id}`, customer])), [data.customers]);
  const clientsByName = useMemo(() => Map.groupBy(data.customers,
    (customer) => customer.label.trim().toLocaleLowerCase('pt-BR')), [data.customers]);
  const [way, setWay] = useState('Francês');
  const [selection, setSelection] = useState<QuoteSelection>({
    routeId: 'sarria',
    startDate: '',
    category: 'Standard',
    occupancy: 'individual',
    travelers: 1,
  });
  const [costs, setCosts] = useState<ManualLodgingCost[]>([]);
  const [complete, setComplete] = useState(false);
  const quote = calculateQuote(selection, costs, complete, relationalUnitPrice(data, selection));
  const selectClient = (value: string) => {
    setClientQuery(value); setPdfError('');
    const matches = clientsByName.get(value.trim().toLocaleLowerCase('pt-BR'));
    const customer = clientOptions.get(value) ?? (matches?.length === 1 ? matches[0] : undefined);
    setCustomerId(customer?.id ?? '');
    if (!customer) return;
    const preference = customerQuote(data, customer.id);
    setSelection({ ...selection, ...preference });
    const route = commercialRoutes.find((item) => item.id === preference.routeId);
    if (route) setWay(route.way);
    setCosts([]); setComplete(false);
  };
  const exportPdf = async () => {
    const customer = data.customers.find((item) => item.id === customerId);
    if (!customer || quote.unitSaleCents === null || quote.totalSaleCents === null) return;
    setExporting(true); setPdfError('');
    try {
      const relationalId = Object.entries(commercialRouteByRelational).find(([, id]) => id === selection.routeId)?.[0];
      await downloadQuotePdf({ customer: customer.label, selection,
        days: data.routes.find((item) => item.id === relationalId)?.days ?? null,
        unitCents: quote.unitSaleCents, totalCents: quote.totalSaleCents });
    } catch (error) {
      setPdfError(error instanceof Error ? error.message : 'Não foi possível gerar o PDF. Tente novamente.');
    } finally { setExporting(false); }
  };
  const change = (patch: Partial<QuoteSelection>) => {
    setSelection({ ...selection, ...patch });
    setComplete(false);
  };
  const changeWay = (value: string) => {
    setWay(value);
    change({ routeId: commercialRoutes.find((entry) => entry.way === value)!.id });
    setCosts([]);
  };
  return (
    <Panel
      title="Orçamento demonstrativo"
      subtitle="Preliminar, sem reserva ou compromisso comercial. Valores por pessoa; informe a quantidade total de pessoas."
    >
      <label className="mb-4 grid gap-2">
        Nome do Cliente
        <input aria-label="Nome do Cliente" list="quote-clients" maxLength={180}
          autoComplete="off" value={clientQuery} onChange={(event) => selectClient(event.target.value)}
          placeholder="Busque e selecione um cliente cadastrado" />
        <datalist id="quote-clients">{[...clientOptions.keys()].map((value) => <option key={value} value={value} />)}</datalist>
      </label>
      {clientQuery && !customerId && <p role="status">Selecione um cliente da lista para importar os dados cadastrados.</p>}
      {customerId && <p className="notice" role="status">Dados preenchidos pela reserva mais recente ou pelo contato comercial do cliente.
        Respostas do formulário de preferências não estão disponíveis nesta base. Confira os campos antes de exportar.</p>}
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        <label>
          Caminho
          <select
            aria-label="Caminho"
            className="w-full"
            value={way}
            onChange={(e) => changeWay(e.target.value)}
          >
            <option>Francês</option>
            <option>Português</option>
          </select>
        </label>
        <label>
          Ponto de partida
          <select
            aria-label="Ponto de partida"
            className="w-full"
            value={selection.routeId}
            onChange={(e) => {
              change({ routeId: e.target.value });
              setCosts([]);
            }}
          >
            {commercialRoutes
              .filter((entry) => entry.way === way)
              .map((entry) => (
                <option key={entry.id} value={entry.id}>
                  {entry.start}
                </option>
              ))}
          </select>
        </label>
        <label>
          Data de início
          <input
            className="w-full"
            type="date"
            min="2027-01-01"
            max="2027-12-31"
            value={selection.startDate}
            onChange={(e) => change({ startDate: e.target.value })}
          />
        </label>
        <label>
          Categoria comercial
          <select
            className="w-full"
            value={selection.category}
            aria-label="Categoria comercial"
            onChange={(e) => change({ category: e.target.value as QuoteSelection['category'] })}
          >
            {commercialCategories.map((category) => (
              <option key={category}>{category}</option>
            ))}
          </select>
        </label>
        <label>
          Ocupação
          <select
            className="w-full"
            value={selection.occupancy}
            aria-label="Ocupação"
            onChange={(e) => change({ occupancy: e.target.value as QuoteSelection['occupancy'] })}
          >
            <option value="individual">Individual</option>
            <option value="duplo">Dupla</option>
          </select>
        </label>
        <label>
          Pessoas
          <input
            className="w-full"
            type="number"
            min={1}
            max={100}
            step={1}
            value={selection.travelers || ''}
            onChange={(e) => change({ travelers: e.target.valueAsNumber })}
          />
        </label>
      </div>
      <p className="my-4">
        Custos manuais em EUR para o grupo inteiro, considerando todas as noites de cada item. São
        valores informados pelo usuário, sem consulta automática de preços. Ocupação dupla usa
        tarifa por pessoa em quarto compartilhado.
      </p>
      <CostEditor
        costs={costs}
        onChange={(next) => {
          setCosts(next);
          setComplete(false);
        }}
      />
      <label className="my-4 flex items-start gap-2">
        <input type="checkbox" checked={complete} onChange={(e) => setComplete(e.target.checked)} />
        Conferi e informei todos os custos de hospedagem desta viagem.
      </label>
      <QuoteSummary selection={selection} costs={costs} quote={quote} />
      <div className="my-4 space-y-2">
        <button className="button primary" disabled={exporting || !customerId || quote.totalSaleCents === null}
          onClick={() => void exportPdf()}>{exporting ? 'Gerando PDF…' : 'Exportar Orçamento em PDF'}</button>
        <p>PDF preliminar. Modelo visual da empresa pendente de fornecimento.</p>
        {pdfError && <p role="alert">{pdfError}</p>}
      </div>
      <div className="mt-6 space-y-6">
        <OperationalRoutePanel routeId={selection.routeId} />
        <ReferenceRoutePanel routeId={selection.routeId} />
        <AccommodationReferencesPanel key={selection.routeId} routeId={selection.routeId} />
      </div>
    </Panel>
  );
}

function QuoteSummary({
  selection,
  costs,
  quote,
}: {
  selection: QuoteSelection;
  costs: ManualLodgingCost[];
  quote: ReturnType<typeof calculateQuote>;
}) {
  return (
    <div className="space-y-4" aria-live="polite">
      <h3>{quote.status}</h3>
      <dl className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <div>
          <dt>Venda por pessoa</dt>
          <dd>{euro(quote.unitSaleCents)}</dd>
        </div>
        <div>
          <dt>Valor total de venda</dt>
          <dd data-testid="commercial-sale">{euro(quote.totalSaleCents)}</dd>
        </div>
        <div>
          <dt>Custos registrados (usuário)</dt>
          <dd>
            {euro(quote.lodgingCents)} · {costs.length} itens · soma dos valores válidos
          </dd>
        </div>
        <div>
          <dt>Resultado parcial</dt>
          <dd data-testid="commercial-result">
            {quote.partialResultCents === null
              ? 'Aguardando dados completos'
              : `${euro(quote.partialResultCents)} (${quote.partialPercent!.toFixed(2)}%)`}
          </dd>
        </div>
      </dl>
      {quote.issues.length > 0 && (
        <ul className="list-disc pl-5">
          {quote.issues.map((issue) => (
            <li key={issue}>{issue}</li>
          ))}
        </ul>
      )}
      <p>
        Resultado parcial = venda total − hospedagens informadas. Percentual sobre a venda. Outros
        custos diretos e despesas podem existir; este resultado não representa lucro apurado.
      </p>
      <button
        type="button"
        className="button primary"
        disabled={quote.status !== 'Orçamento preliminar'}
        onClick={() =>
          exportCsv('t4f-orcamento-preliminar-eur.csv', [
            {
              tipo: 'Orçamento preliminar — demonstrativo',
              id: '',
              city: '',
              stage: '',
              amount: '',
              moeda: 'EUR',
              ...selection,
              ...quote,
              fonte: commercialSource.document,
              origem: commercialSource.provenance,
              referencia: commercialSource.referenceYear,
              registro: commercialSource.recordedAt,
              unidade: 'Valores monetários em centavos de EUR',
              custos:
                'Manuais, informados e conferidos pelo usuário; outros custos e despesas não incluídos',
            },
            ...costs.map((cost) => ({
              tipo: 'Custo manual de hospedagem',
              ...cost,
              moeda: 'EUR',
              unidade: 'Valor informado em euros',
            })),
          ])
        }
      >
        Exportar orçamento preliminar
      </button>
      <p>Rascunho mantido apenas nesta página; sair ou recarregar descarta os valores.</p>
    </div>
  );
}

export default function Commercial() {
  return (
    <>
      <PageHeading
        eyebrow="CATÁLOGO DOCUMENTAL · EUR"
        title="Gerador de orçamento"
        description="Busque um cliente e prepare uma proposta com os dados e preços da base relacional 2027 em EUR. Os filtros dos painéis não alteram o orçamento."
      />
      <div className="notice">
        Clientes, preferências cadastradas e tarifas: base relacional 2027 em EUR.
        Os percursos documentais abaixo complementam a consulta. Disponibilidade sujeita à confirmação.
      </div>
      <QuoteForm />
      <Catalog />

    </>
  );
}
