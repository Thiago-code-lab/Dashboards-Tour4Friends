import { z } from 'zod';
import type { Dataset } from '../../types/domain';
import { validateDataset } from '../validation/dataset';
import { addDays } from '../hospitality/capacity';

export const tableNames = ['cliente', 'grupo', 'cidade', 'categoria', 'roteiro', 'preco_roteiro',
  'roteiro_etapa', 'parceiro', 'roteiro_parceiro', 'saida', 'lead', 'reserva',
  'reserva_viajante', 'pagamento', 'custo_saida', 'hospedagem_saida', 'pesquisa'] as const;
export type RelationalRow = Record<string, string>;
export type RelationalTables = Record<(typeof tableNames)[number], RelationalRow[]>;
const bundleSchema = z.object({ source: z.string().min(1).max(100), filename: z.string().max(180),
  sha256: z.string().length(64), views: z.array(z.string()).default([]),
  tables: z.record(z.string(), z.array(z.record(z.string(), z.string().max(4000))).max(30000)) });

const primaryKeys: Readonly<Record<string, readonly string[]>> = {
  cliente: ['codigo_cliente'], grupo: ['codigo_grupo'], cidade: ['codigo_cidade'], categoria: ['codigo_categoria'],
  roteiro: ['codigo_roteiro'], preco_roteiro: ['codigo_roteiro', 'codigo_categoria', 'tipo_quarto'],
  roteiro_etapa: ['codigo_roteiro', 'ordem'], parceiro: ['codigo_parceiro'],
  roteiro_parceiro: ['codigo_roteiro', 'codigo_parceiro'], saida: ['codigo_saida'], lead: ['codigo_contato'],
  reserva: ['codigo_reserva'], reserva_viajante: ['codigo_reserva', 'codigo_cliente'], pagamento: ['codigo_pagamento'],
  custo_saida: ['codigo_custo'], hospedagem_saida: ['codigo_hospedagem'], pesquisa: ['codigo_resposta'],
};
const references: readonly [string, string, string, string, boolean?][] = [
  ['preco_roteiro','codigo_roteiro','roteiro','codigo_roteiro'], ['preco_roteiro','codigo_categoria','categoria','codigo_categoria'],
  ['roteiro_etapa','codigo_roteiro','roteiro','codigo_roteiro'], ['roteiro_etapa','codigo_cidade','cidade','codigo_cidade'],
  ['parceiro','codigo_cidade','cidade','codigo_cidade'], ['parceiro','codigo_categoria','categoria','codigo_categoria'],
  ['roteiro_parceiro','codigo_roteiro','roteiro','codigo_roteiro'], ['roteiro_parceiro','codigo_parceiro','parceiro','codigo_parceiro'],
  ['saida','codigo_roteiro','roteiro','codigo_roteiro'], ['saida','codigo_grupo','grupo','codigo_grupo',true],
  ['saida','codigo_cliente_lider','cliente','codigo_cliente',true], ['lead','codigo_cliente','cliente','codigo_cliente',true],
  ['lead','codigo_roteiro_interesse','roteiro','codigo_roteiro'], ['lead','codigo_categoria_interesse','categoria','codigo_categoria'],
  ['reserva','codigo_cliente_titular','cliente','codigo_cliente'], ['reserva','codigo_contato_comercial','lead','codigo_contato'],
  ['reserva','codigo_saida_contratada','saida','codigo_saida'], ['reserva','codigo_categoria','categoria','codigo_categoria'],
  ['reserva_viajante','codigo_reserva','reserva','codigo_reserva'], ['reserva_viajante','codigo_cliente','cliente','codigo_cliente'],
  ['pagamento','codigo_reserva','reserva','codigo_reserva'], ['custo_saida','codigo_saida','saida','codigo_saida'],
  ['custo_saida','codigo_parceiro','parceiro','codigo_parceiro',true], ['custo_saida','codigo_hospedagem','hospedagem_saida','codigo_hospedagem',true],
  ['hospedagem_saida','codigo_saida','saida','codigo_saida'], ['hospedagem_saida','codigo_parceiro','parceiro','codigo_parceiro'],
  ['pesquisa','codigo_reserva','reserva','codigo_reserva'], ['pesquisa','codigo_cliente','cliente','codigo_cliente',true],
];

export function validateTables(input: Record<string, RelationalRow[]>): RelationalTables {
  for (const name of tableNames) {
    if (!Array.isArray(input[name])) throw new Error(`Tabela/aba obrigatória ausente: ${name}.`);
    const keys = input[name].map((row) => primaryKeys[name].map((column) => {
      if (!row[column]) throw new Error(`${name}: chave obrigatória ${column} ausente.`);
      return row[column];
    }).join(':'));
    if (new Set(keys).size !== keys.length) throw new Error(`${name}: chave duplicada.`);
  }
  const indexes = new Map<string, Set<string>>();
  for (const [table, column, parent, parentKey, nullable] of references) {
    const key = `${parent}:${parentKey}`;
    if (!indexes.has(key)) indexes.set(key, new Set(input[parent].map((row) => row[parentKey])));
    for (const row of input[table]) if (!(nullable && !row[column]) && !indexes.get(key)!.has(row[column]))
      throw new Error(`${table}.${column}: vínculo órfão ${row[column] || '(vazio)'}.`);
  }
  return input as RelationalTables;
}

const numeric = (value: string): number => z.coerce.number().finite().nonnegative().parse(value);
const category = (value: string): 'Premium' | 'Conforto' | 'Alternativa' =>
  z.enum(['Premium','Conforto','Alternativa']).parse(value === 'Economica' ? 'Alternativa' : value);
const boolean = (value: string): boolean => z.enum(['sim', 'não']).parse(value) === 'sim';
const index = (rows: RelationalRow[], key: string): Map<string, RelationalRow> => new Map(rows.map((row) => [row[key], row]));
const grouped = (rows: RelationalRow[], key: string): Map<string, RelationalRow[]> => Map.groupBy(rows, (row) => row[key]);

function reservation(row: RelationalRow, travelers: RelationalRow[]): Dataset['bookings'][number] {
  const roomTypes = new Map<string, number>();
  for (const traveler of travelers) roomTypes.set(traveler.tipo_quarto, (roomTypes.get(traveler.tipo_quarto) ?? 0) + 1);
  return { id: row.codigo_reserva, customerId: row.codigo_cliente_titular,
    leadId: row.codigo_contato_comercial, departureId: row.codigo_saida_contratada,
    travelerIds: travelers.map((traveler) => traveler.codigo_cliente),
    travelerRooms: travelers.map((traveler) => ({ customerId: traveler.codigo_cliente,
      type: z.enum(['single','duplo casal','duplo twin','triplo']).parse(traveler.tipo_quarto) })),
    bookedAt: row.data_contratacao, confirmedAt: row.data_confirmacao || null,
    status: ({ confirmada: 'confirmed', pendente: 'pending', cancelada: 'cancelled' } as const)[z.enum(['confirmada','pendente','cancelada']).parse(row.situacao)],
    category: category(row.codigo_categoria), totalAmount: numeric(row.valor_total_reserva),
    formComplete: boolean(row.ficha_cadastro_completa), cancellationReason: row.motivo_cancelamento || null,
    occupancy: [...roomTypes.keys()].every((type) => type === 'single') ? 'individual' : 'duplo',
    roomCount: [...roomTypes].reduce((total, [type, count]) => total + Math.ceil(count / (type === 'single' ? 1 : type === 'triplo' ? 3 : 2)), 0),
  };
}

export function buildRelationalDataset(input: unknown): Dataset {
  const bundle = bundleSchema.parse(input), t = validateTables(bundle.tables);
  const historical = bundle.source.includes('2026');
  const referenceDate = historical ? '2026-12-05' : '2027-10-24';
  const cities = index(t.cidade,'codigo_cidade'), routes = index(t.roteiro,'codigo_roteiro');
  const partners = index(t.parceiro,'codigo_parceiro'), departures = index(t.saida,'codigo_saida');
  const stages = grouped(t.roteiro_etapa,'codigo_roteiro'), links = grouped(t.roteiro_parceiro,'codigo_parceiro');
  const travelers = grouped(t.reserva_viajante,'codigo_reserva'), reservations = grouped(t.reserva,'codigo_saida_contratada');
  const sourcePrices = new Map<string, Dataset['prices'] extends (infer P)[] | undefined ? P : never>();
  for (const row of t.preco_roteiro) {
    if (row.tipo_quarto === 'triplo') continue;
    const occupancy = row.tipo_quarto === 'single' ? 'individual' : 'duplo';
    const value = { routeId: row.codigo_roteiro, category: category(row.codigo_categoria), occupancy, unitCents: Math.round(numeric(row.valor_por_pessoa) * 100) } as const;
    const key = `${value.routeId}:${value.category}:${occupancy}`;
    if (sourcePrices.has(key) && sourcePrices.get(key)!.unitCents !== value.unitCents) throw new Error(`Tarifas duplas distintas: ${key}.`);
    sourcePrices.set(key,value);
  }
  const data: Dataset = {
    metadata: { source_type: 'relational_demo', profile: 'relational_2027', datasetId: bundle.source,
      version: `${bundle.source}-v2`, seed: 0, generatedAt: '2026-12-05T00:00:00Z', referenceDate,
      historyStart: `${[...t.saida.map((row) => row.data_inicio)].sort()[0]?.slice(0,7) ?? '2026-01'}-01`,
      historyEnd: historical ? '2026-11-30' : '2027-09-30', currency: 'EUR',
      sourceFilename: bundle.filename, sourceSha256: bundle.sha256, sourceViews: bundle.views,
      importedTables: Object.fromEntries(tableNames.map((name) => [name,t[name].length])) },
    cities: t.cidade.map((row) => ({ id: row.codigo_cidade, name: row.nome, country: row.pais })),
    customers: t.cliente.map((row) => ({ id: row.codigo_cliente, label: row.nome, city: row.cidade.replace(/\s*[-/]\s*[A-Z]{2}$/, '').trim(),
      state: /[-/]\s*([A-Z]{2})$/.exec(row.cidade)?.[1], age: numeric(row.idade), sex: z.enum(['F','M']).parse(row.sexo) })),
    routes: t.roteiro.map((row) => ({ id: row.codigo_roteiro, name: row.nome_completo, shortName: row.nome_curto,
      modality: ({ 'a pé': 'A pé', bicicleta: 'Bicicleta', cultural: 'Cultural' } as const)[z.enum(['a pé','bicicleta','cultural']).parse(row.tipo)],
      country: [...new Set((stages.get(row.codigo_roteiro) ?? []).map((stage) => cities.get(stage.codigo_cidade)!.pais))].join(' / ') || 'Portugal / Espanha',
      days: row.numero_dias ? numeric(row.numero_dias) : null,
      distanceKm: row.distancia_total_km ? numeric(row.distancia_total_km) : null,
      stages: (stages.get(row.codigo_roteiro) ?? []).sort((a,b) => numeric(a.ordem)-numeric(b.ordem)).map((stage) => cities.get(stage.codigo_cidade)!.nome),
      way: row.codigo_roteiro <= 'ROT-003' ? 'Francês' : 'Português' })),
    routeNights: t.roteiro_etapa.map((row) => ({ id: `${row.codigo_roteiro}:${row.ordem}`, routeId: row.codigo_roteiro,
      order: numeric(row.ordem), day: numeric(row.dia_inicio_etapa), nights: numeric(row.noites), cityId: row.codigo_cidade,
      city: cities.get(row.codigo_cidade)!.nome, country: cities.get(row.codigo_cidade)!.pais, kind: row.tipo_etapa })),
    departures: t.saida.map((row) => ({ id: row.codigo_saida, routeId: row.codigo_roteiro, date: row.data_inicio,
      endDate: addDays(row.data_inicio,numeric(routes.get(row.codigo_roteiro)!.numero_dias)-1),
      capacity: numeric(row.numero_vagas_grupo), transferConfirmed: boolean(row.transfer_confirmado), transferDue: addDays(row.data_inicio,-30),
      travelKind: z.enum(['individual','casal','grupo']).parse(row.tipo_saida) })),
    bookings: t.reserva.map((row) => reservation(row,travelers.get(row.codigo_reserva) ?? [])),
    leads: t.lead.map((row) => ({ id: row.codigo_contato, routeId: row.codigo_roteiro_interesse, customerId: row.codigo_cliente || undefined,
      category: category(row.codigo_categoria_interesse), createdAt: row.data_primeiro_contato, channel: row.canal_origem,
      stage: ({ novo:'new',qualificado:'qualified','proposta enviada':'proposal',proposta:'proposal',fechou:'won',perdeu:'lost',perdido:'lost' } as const)[z.enum(['novo','qualificado','proposta enviada','proposta','fechou','perdeu','perdido']).parse(row.situacao)],
      potentialValue: numeric(row.valor_estimado_venda) })),
    partners: t.parceiro.map((row) => ({ id: row.codigo_parceiro, sourceId: row.codigo_parceiro, name: row.nome,
      routeId: links.get(row.codigo_parceiro)?.[0]?.codigo_roteiro ?? null,
      routeIds: (links.get(row.codigo_parceiro) ?? []).map((link) => link.codigo_roteiro), cityId: row.codigo_cidade,
      locality: cities.get(row.codigo_cidade)!.nome, country: cities.get(row.codigo_cidade)!.pais,
      rooms: numeric(row.numero_quartos), category: category(row.codigo_categoria), hotelCategory: z.enum(['Premium','Conforto','Economica']).parse(row.codigo_categoria) })),
    allocations: t.hospedagem_saida.map((row) => { const partner = partners.get(row.codigo_parceiro)!;
      const categories = new Set((reservations.get(row.codigo_saida) ?? []).filter((r) => r.situacao !== 'cancelada').map((r) => category(r.codigo_categoria)));
      if (categories.size > 1) throw new Error(`${row.codigo_saida}: não há rateio de vagas por categoria na fonte.`);
      const contract = [...categories][0] ?? category((reservations.get(row.codigo_saida) ?? [])[0]?.codigo_categoria ?? partner.codigo_categoria);
      return { id: row.codigo_hospedagem, departureId: row.codigo_saida, partnerId: row.codigo_parceiro,
        locality: cities.get(partner.codigo_cidade)!.nome, date: row.data_hospedagem, category: contract,
        hotelCategory: category(partner.codigo_categoria), partnerCategory: partner.codigo_categoria,
        capacity: numeric(row.quantidade_vagas_contratadas), confirmed: boolean(row.confirmado_pelo_hotel) }; }),
    prices: [...sourcePrices.values()],
    costs: t.custo_saida.map((row) => ({ id: row.codigo_custo, departureId: row.codigo_saida, category: row.tipo,
      date: row.data, budget: numeric(row.valor_orcado), amount: numeric(row.valor_real_ou_estimado),
      status: departures.get(row.codigo_saida)!.data_inicio <= referenceDate ? 'realized' : 'estimated' })),
    payments: t.pagamento.map((row) => ({ id: row.codigo_pagamento, bookingId: row.codigo_reserva, date: row.data_recebimento, amount: numeric(row.valor_recebido) })),
    feedback: t.pesquisa.map((row) => ({ id: row.codigo_resposta, bookingId: row.codigo_reserva, customerId: row.codigo_cliente || undefined,
      date: row.data_resposta, nps: numeric(row.nota_geral_0_10), service: numeric(row.nota_atendimento_0_10),
      accommodation: numeric(row.nota_hospedagem_0_10), logistics: numeric(row.nota_logistica_0_10), comment: row.comentario ?? '' })),
  };
  return validateDataset(data);
}
