import { readFile, writeFile } from 'node:fs/promises';
import Papa from 'papaparse';
import { z } from 'zod';
import { validateDataset } from '../src/lib/validation/dataset';
import type { Dataset } from '../src/types/domain';

type Row = Record<string, string>;
const base = new URL('../public/data/relational-2027/', import.meta.url);
const tableNames = [
  'categoria',
  'cidade',
  'cliente',
  'grupo',
  'roteiro',
  'preco_roteiro',
  'roteiro_etapa',
  'parceiro',
  'roteiro_parceiro',
  'saida',
  'lead',
  'reserva',
  'reserva_viajante',
  'pagamento',
  'custo_saida',
  'hospedagem_saida',
  'pesquisa',
] as const;
const numeric = z
  .string()
  .regex(/^\d+(\.\d+)?$/)
  .transform(Number)
  .pipe(z.number().finite().nonnegative());
const amount = (value: string): number => numeric.parse(value);
const yes = (value: string): boolean => z.enum(['sim', 'não']).parse(value) === 'sim';
const optionalNumber = (value: string): number | null => (value === '' ? null : amount(value));
const category = (value: string): 'Premium' | 'Conforto' | 'Alternativa' =>
  z
    .enum(['Premium', 'Conforto', 'Alternativa'])
    .parse(value === 'Economica' ? 'Alternativa' : value);
const dateOffset = (value: string, offset: number): string => {
  const date = new Date(`${z.iso.date().parse(value)}T12:00:00Z`);
  date.setUTCDate(date.getUTCDate() + offset);
  return date.toISOString().slice(0, 10);
};

async function readTable(name: string): Promise<[string, Row[]]> {
  const text = await readFile(new URL(`tables/${name}.csv`, base), 'utf8');
  const parsed = Papa.parse<Row>(text, {
    header: true,
    delimiter: ';',
    skipEmptyLines: true,
    transformHeader: (header) => header.replace(/^\uFEFF/, ''),
  });
  if (parsed.errors.length) throw new Error(`${name}: ${parsed.errors[0].message}`);
  if (!parsed.data.length) throw new Error(`${name}: tabela vazia`);
  return [name, parsed.data];
}

const tables = Object.fromEntries(await Promise.all(tableNames.map(readTable)));
const cities = new Map(tables.cidade.map((row) => [row.codigo_cidade, row]));
const stages = Map.groupBy(tables.roteiro_etapa, (row) => row.codigo_roteiro);
const travelers = Map.groupBy(tables.reserva_viajante, (row) => row.codigo_reserva);
const partnerRoutes = Map.groupBy(tables.roteiro_parceiro, (row) => row.codigo_parceiro);
const routes = new Map(tables.roteiro.map((row) => [row.codigo_roteiro, row]));
const reservations = new Map(tables.reserva.map((row) => [row.codigo_saida_contratada, row]));
const partners = new Map(tables.parceiro.map((row) => [row.codigo_parceiro, row]));
const statuses = { confirmada: 'confirmed', pendente: 'pending', cancelada: 'cancelled' } as const;
const leadStages = {
  novo: 'new',
  qualificado: 'qualified',
  'proposta enviada': 'proposal',
  fechou: 'won',
  perdeu: 'lost',
} as const;

const payload: Dataset = {
  metadata: {
    source_type: 'synthetic_demo',
    profile: 'relational_2027',
    version: 't4f-relational-2027-v1',
    seed: 0,
    generatedAt: '2026-12-04T00:00:00Z',
    referenceDate: '2027-10-24',
    historyStart: '2027-05-01',
    historyEnd: '2027-09-30',
    currency: 'EUR',
    notes: [
      'Cenário fictício em 24/10/2027, derivado das 17 tabelas CSV entregues. Valores em EUR, sem conversão cambial.',
      '20 reservas: 18 confirmadas, uma pendente e uma cancelada; 20 leads fechados representam contratos, não o funil completo.',
      'Lisboa a pé sem duração, distância, etapas, preço ou vendas. Econômica/Alternativa e triplo sem tarifas ou vendas.',
      'SJPP 40 dias/32 caminhadas é uma adaptação simulada com trechos longos; validar o percurso antes de uso comercial.',
      'Custos consolidados em 40% das vendas ativas; não há rateio por fornecedor. Hotéis, confirmações e contatos são fictícios.',
      'Categorias das vagas seguem o contrato. Onde não há Premium, o hotel é Conforto. Os dados preservam as duas categorias.',
      'Previsão usa apenas maio a setembro de 2027: cinco meses completos, insuficientes para validação sazonal anual.',
      'As proporções 70%/30% usam reservas; mulheres são 75% dos 20 clientes, aproximação de 73%.',
    ],
  },
  routes: tables.roteiro.map((row) => ({
    id: row.codigo_roteiro,
    name: row.nome_completo,
    shortName: row.nome_curto,
    modality: 'A pé',
    country:
      [
        ...new Set(
          (stages.get(row.codigo_roteiro) ?? []).map(
            (stage) => cities.get(stage.codigo_cidade)!.pais,
          ),
        ),
      ].join(' / ') || 'Portugal / Espanha',
    days: optionalNumber(row.numero_dias),
    distanceKm: optionalNumber(row.distancia_total_km),
    stages: (stages.get(row.codigo_roteiro) ?? [])
      .sort((a, b) => amount(a.ordem) - amount(b.ordem))
      .map((stage) => cities.get(stage.codigo_cidade)!.nome),
    way: row.codigo_roteiro <= 'ROT-003' ? 'Francês' : 'Português',
  })),
  customers: tables.cliente.map((row) => ({
    id: row.codigo_cliente,
    label: row.nome,
    city: row.cidade,
    age: amount(row.idade),
    sex: z.enum(['F', 'M']).parse(row.sexo),
  })),
  departures: tables.saida.map((row) => ({
    id: row.codigo_saida,
    routeId: row.codigo_roteiro,
    date: row.data_inicio,
    endDate: dateOffset(row.data_inicio, amount(routes.get(row.codigo_roteiro)!.numero_dias) - 1),
    capacity: amount(row.numero_vagas_grupo),
    transferConfirmed: yes(row.transfer_confirmado),
    transferDue: dateOffset(row.data_inicio, -30),
  })),
  bookings: tables.reserva.map((row) => ({
    id: row.codigo_reserva,
    customerId: row.codigo_cliente_titular,
    travelerIds: (travelers.get(row.codigo_reserva) ?? []).map(
      (traveler) => traveler.codigo_cliente,
    ),
    leadId: row.codigo_contato_comercial,
    departureId: row.codigo_saida_contratada,
    bookedAt: row.data_contratacao,
    confirmedAt: row.data_confirmacao || null,
    status: statuses[z.enum(['confirmada', 'pendente', 'cancelada']).parse(row.situacao)],
    category: category(row.codigo_categoria),
    totalAmount: amount(row.valor_total_reserva),
    formComplete: yes(row.ficha_cadastro_completa),
    cancellationReason: row.motivo_cancelamento || null,
  })),
  leads: tables.lead.map((row) => ({
    id: row.codigo_contato,
    routeId: row.codigo_roteiro_interesse,
    category: category(row.codigo_categoria_interesse),
    createdAt: row.data_primeiro_contato,
    channel: row.canal_origem,
    stage:
      leadStages[
        z.enum(['novo', 'qualificado', 'proposta enviada', 'fechou', 'perdeu']).parse(row.situacao)
      ],
    potentialValue: amount(row.valor_estimado_venda),
  })),
  partners: tables.parceiro.map((row) => ({
    id: row.codigo_parceiro,
    name: row.nome,
    routeId: partnerRoutes.get(row.codigo_parceiro)?.[0]?.codigo_roteiro ?? null,
    routeIds: (partnerRoutes.get(row.codigo_parceiro) ?? []).map((link) => link.codigo_roteiro),
    locality: cities.get(row.codigo_cidade)!.nome,
    rooms: amount(row.numero_quartos),
    category: category(row.codigo_categoria),
  })),
  allocations: tables.hospedagem_saida.map((row) => ({
    id: row.codigo_hospedagem,
    departureId: row.codigo_saida,
    partnerId: row.codigo_parceiro,
    locality: cities.get(partners.get(row.codigo_parceiro)!.codigo_cidade)!.nome,
    date: row.data_hospedagem,
    category: category(reservations.get(row.codigo_saida)!.codigo_categoria),
    hotelCategory: category(partners.get(row.codigo_parceiro)!.codigo_categoria),
    capacity: amount(row.quantidade_vagas_contratadas),
    confirmed: yes(row.confirmado_pelo_hotel),
  })),
  costs: tables.custo_saida.map((row) => ({
    id: row.codigo_custo,
    departureId: row.codigo_saida,
    category: row.tipo,
    date: row.data,
    budget: amount(row.valor_orcado),
    amount: amount(row.valor_real_ou_estimado),
    status:
      z.enum(['já pago', 'ainda estimado']).parse(row.situacao) === 'já pago'
        ? 'realized'
        : 'estimated',
  })),
  payments: tables.pagamento.map((row) => ({
    id: row.codigo_pagamento,
    bookingId: row.codigo_reserva,
    date: row.data_recebimento,
    amount: amount(row.valor_recebido),
  })),
  feedback: tables.pesquisa.map((row) => ({
    id: row.codigo_resposta,
    bookingId: row.codigo_reserva,
    customerId: row.codigo_cliente,
    date: row.data_resposta,
    nps: amount(row.nota_geral_0_10),
    service: amount(row.nota_atendimento_0_10),
    accommodation: amount(row.nota_hospedagem_0_10),
    logistics: amount(row.nota_logistica_0_10),
    comment: row.comentario,
  })),
};

const data = validateDataset(payload);
await writeFile(new URL('dataset.json', base), JSON.stringify(data, null, 2) + '\n');
process.stdout.write('Base relacional 2027 validada e exportada: 20 reservas, moeda EUR.\n');
