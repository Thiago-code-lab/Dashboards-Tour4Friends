import { useState } from 'react';
import { Badge, DataTable, Panel, Progress } from './ui';
import { Dialog } from './dialog';
import { dateLabel, percent } from '../lib/format';
import { exportCsv } from '../lib/csv';
import { capacitySource, contactRequest, type HotelQuery, type StayPlan } from '../lib/hospitality/capacity';

const scoreNames = ['', 'Crítica', 'Baixa', 'Média', 'Alta', 'Referência'];
const scoreTones = ['', 'red', 'orange', 'amber', 'green', 'blue'];
export function CapacityScore({ capacity }: { capacity: StayPlan['structural'] }) {
  return capacity ? <><Badge tone={scoreTones[capacity.score]}>{capacity.score}/5 · {scoreNames[capacity.score]}</Badge>
    <small className="block mt-2">{capacity.bedsEstimate}</small></> : <Badge>Nota não informada</Badge>;
}
export function HotelName({ row }: { row: StayPlan }) {
  const hotel = row.candidates[0]?.partner;
  return hotel ? <><strong>{hotel.name}</strong><small className="block">{hotel.sourceId ?? hotel.id} · {hotel.hotelCategory} · {hotel.rooms ?? 'Não informados'} quartos</small>
    {row.candidates.length > 1 && <small className="block">Alternativas: {row.candidates.slice(1).map((item) => `${item.partner.sourceId ?? item.partner.id} — ${item.partner.name}`).join('; ')}</small>}</> : <span>Sem parceiro vinculado ao roteiro nesta categoria</span>;
}
export function HotelOccupancy({ row }: { row: StayPlan }) {
  const hotel = row.candidates[0];
  if (!hotel) return <span>Disponibilidade não informada</span>;
  return <div className="hotel-occupancy"><strong>{hotel.status}</strong>
    <p>{hotel.current.travelers} pessoas T4F · {hotel.current.rooms ?? 'Não informado'} / {hotel.partner.rooms ?? 'Não informado'} quartos comprometidos</p>
    <p>Saldo antes da consulta: {hotel.availableRooms ?? 'Não informado'} quartos</p>
    <p>Com esta consulta: {hotel.projectedRooms ?? 'Não informado'} quartos · {percent(hotel.projectedOccupancy)}</p>
    {hotel.projectedOccupancy !== null && <Progress value={hotel.projectedOccupancy} tone={hotel.projectedOccupancy >= 80 ? 'orange' : 'blue'} />}
    {hotel.projectedRooms !== null && hotel.partner.rooms !== undefined && hotel.projectedRooms > hotel.partner.rooms &&
      <strong className="risk-text">Faltam {hotel.projectedRooms - hotel.partner.rooms} quartos</strong>}
  </div>;
}
export function planExport(row: StayPlan): Record<string, unknown> {
  const hotel = row.candidates[0];
  return { dia: row.day, etapa: row.stage, data: row.date, cidade: row.city, pais: row.country,
    nota: row.structural?.score ?? '', estimativa_leitos: row.structural?.bedsEstimate ?? '',
    parceiro: hotel?.partner.sourceId ?? '', hotel: hotel?.partner.name ?? '', categoria: hotel?.partner.hotelCategory ?? '',
    quartos_cadastrados: hotel?.partner.rooms ?? '', quartos_comprometidos: hotel?.current.rooms ?? '',
    quartos_apos_consulta: hotel?.projectedRooms ?? '', status: hotel?.status ?? 'Sem parceiro elegível',
    acao: row.action, fallback_conforto: row.fallback };
}

export function StructuralCapacityPanel() {
  const [sheet, setSheet] = useState('all');
  const sheets = [...new Set(capacitySource.records.map((row) => row.sheet))];
  const rows = capacitySource.records.filter((row) => sheet === 'all' || row.sheet === sheet);
  return <Panel title="Capacidade estrutural por cidade e caminho" subtitle="Notas da planilha fornecida · estimativas de leitos privados, sem ocupação por data">
    <label className="inline-select mb-4">Caminho de referência<select aria-label="Caminho de referência" value={sheet} onChange={(event) => setSheet(event.target.value)}>
      <option value="all">Todos os cinco caminhos</option>{sheets.map((item) => <option key={item}>{item}</option>)}</select></label>
    <div className="structural-score-bars" aria-label="Distribuição das notas de capacidade">{[1,2,3,4,5].map((score) => {
      const count = rows.filter((row) => row.score === score).length;
      return <div key={score}><strong>Nota {score} · {scoreNames[score]}</strong><Progress value={rows.length ? count / rows.length * 100 : 0} /><span>{count} cidades/trechos</span></div>;
    })}</div>
    <p className="panel-note">Norte e Primitivo são referências estruturais, sem saídas ou hotéis vinculados na base 2027.
      Notas e faixas estimadas são preservadas como informadas, mesmo quando diferem da escala geral. A planilha não traz data de atualização verificada ou diárias hoteleiras.</p>
    <DataTable label="Capacidade estrutural das cidades" rows={rows} rowKey={(row) => row.id} searchText={(row) => `${row.city} ${row.sheet}`}
      columns={[
        { key: 'score', label: 'Nota', value: (row) => row.score, render: (row) => <CapacityScore capacity={row} /> },
        { key: 'city', label: 'Cidade', value: (row) => row.city },
        { key: 'way', label: 'Caminho', value: (row) => row.sheet },
        { key: 'stage', label: 'Trecho da referência', value: (row) => row.stage },
        { key: 'note', label: 'Observação da planilha', value: (row) => row.note },
      ]} onExport={(exported) => exportCsv('t4f-capacidade-estrutural.csv', exported)} />
    <a className="text-link" href={`${import.meta.env.BASE_URL}data/${capacitySource.source}`} download>Baixar planilha de origem</a>
  </Panel>;
}

export function ContactHotels({ plans, query, routeName, onClose }: { plans: StayPlan[]; query: HotelQuery; routeName: string; onClose: () => void }) {
  const [copyStatus, setCopyStatus] = useState('');
  const text = contactRequest(plans, query, routeName);
  const copy = async () => {
    try { await navigator.clipboard.writeText(text); setCopyStatus('Texto copiado. Nenhuma mensagem foi enviada.'); }
    catch { setCopyStatus('Não foi possível copiar automaticamente. Selecione e copie o texto abaixo.'); }
  };
  return <Dialog title="Lista de hotéis para contactar na viagem consultada" onClose={onClose}>
    <p>{routeName} · {query.travelers} viajantes · {query.rooms} quartos · {query.roomType} · {plans.length} noites</p>
    <p className="panel-note">Solicitação de disponibilidade; nenhum hotel foi contactado e nenhuma pré-reserva foi gravada.</p>
    <button className="button primary my-4" onClick={() => void copy()}>Copiar Roteiro de Solicitação de Bloqueio</button>
    {copyStatus && <p role="status">{copyStatus}</p>}
    <ol className="hotel-contact-list">{[...plans].sort((a, b) => a.day - b.day).map((row) => <li key={row.id}>
      <h3>Dia {row.day} · {row.city} · {dateLabel(row.date)} · 1 noite</h3>
      <CapacityScore capacity={row.structural} /><p>{(row.structural?.score ?? 6) <= 2 ? 'Contactar primeiro' : 'Contactar na 2ª onda'}</p>
      <HotelName row={row} /><HotelOccupancy row={row} /><p>{row.action}</p>
      {row.fallback && <p className="hotel-fallback">Fallback Conforto (cidade sem hotel Premium)</p>}
    </li>)}</ol>
    <label className="block mt-4">Texto da solicitação<textarea aria-label="Texto da solicitação de bloqueio" className="hotel-request-text" readOnly value={text} /></label>
  </Dialog>;
}
