import { Bar, BarChart, CartesianGrid, Cell, Pie, PieChart, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts';
import { monthLabel, number, percent } from '../lib/format';
import { ChartData } from './chart-data';
import { Empty } from './ui';

type ValueRow = { name: string; value: number };
const statusColors = ['#177e70', '#d58a32', '#8190a5'];
const months = ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun', 'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'];

export function ReservationDonut({ rows }: { rows: ValueRow[] }) {
  const total = rows.reduce((sum, row) => sum + row.value, 0);
  if (!total) return <Empty />;
  const confirmed = rows.find((row) => row.name === 'Confirmadas')?.value ?? 0;
  return <>
    <div className="reservation-composition">
      <div className="reservation-ring" role="img" aria-label={`Reservas por situação: ${rows.map((row) => `${row.name} ${row.value}`).join(', ')}`}>
        <ResponsiveContainer width="100%" height="100%">
          <PieChart><Pie data={rows} dataKey="value" nameKey="name" innerRadius="67%" outerRadius="90%"
            paddingAngle={3} cornerRadius={5} stroke="none" isAnimationActive={false}>
            {rows.map((row, index) => <Cell key={row.name} fill={statusColors[index % statusColors.length]} />)}
          </Pie><Tooltip formatter={(value, name) => [number(Number(value)), String(name)]} /></PieChart>
        </ResponsiveContainer>
        <div className="reservation-ring-center" aria-hidden="true"><strong>{percent(confirmed / total * 100)}</strong><span>confirmadas</span></div>
      </div>
      <div className="reservation-key">
        {rows.map((row, index) => <div key={row.name} className={`reservation-key-row status-${index}`}>
          <span className="composition-swatch" /><span>{row.name}</span><strong>{number(row.value)}</strong>
          <small>{percent(row.value / total * 100)}</small>
        </div>)}
        <p>{number(total)} reservas no período</p>
      </div>
    </div>
    <ChartData title="Reservas por situação" columns={['Situação', 'Reservas', 'Participação']}
      rows={rows.map((row) => [row.name, row.value, percent(row.value / total * 100)])} />
  </>;
}

type SeasonMonth = { month: number; n: number; mean: number | null };
export function SeasonalityCalendar({ rows }: { rows: SeasonMonth[] }) {
  const maximum = Math.max(0, ...rows.map((row) => row.mean ?? 0));
  return <>
    <div className="season-calendar" role="img" aria-label={`Calendário da demanda mensal. ${rows.map((row) => `${months[row.month - 1]}: ${row.n ? number(row.mean) + ' viajantes em média' : 'sem histórico'}`).join('; ')}`}>
      {rows.map((row) => {
        const level = !row.n ? 'unknown' : !row.mean || !maximum ? '0' : String(Math.min(4, Math.ceil(row.mean / maximum * 4)));
        return <div className={`season-tile season-level-${level}`} key={row.month}
          title={`${months[row.month - 1]}: ${row.n ? `${number(row.mean)} viajantes em média, ${row.n} ano(s) observado(s)` : 'sem meses completos observados'}`}>
          <span>{months[row.month - 1]}</span><strong>{row.n ? number(row.mean) : '—'}</strong>
          <small>{row.n ? `${row.n} ${row.n === 1 ? 'ano observado' : 'anos observados'}` : 'sem histórico'}</small>
        </div>;
      })}
    </div>
    <div className="season-scale"><span>Menor demanda</span><i className="season-level-0" /><i className="season-level-1" /><i className="season-level-2" /><i className="season-level-3" /><i className="season-level-4" /><span>Maior demanda</span></div>
    <ChartData title="Média de viajantes" columns={['Mês', 'Anos observados', 'Média de viajantes']}
      rows={rows.map((row) => [months[row.month - 1], row.n, row.mean])} />
  </>;
}

export function VolumeDistribution({ rows }: { rows: ValueRow[] }) {
  if (!rows.some((row) => row.value > 0)) return <Empty />;
  return <>
    <div className="chart volume-distribution" role="img" aria-label="Distribuição dos meses por volume de viajantes">
      <ResponsiveContainer width="100%" height="100%"><BarChart data={rows} barCategoryGap="24%" margin={{ top: 24, right: 12, left: -18, bottom: 10 }}>
        <CartesianGrid vertical={false} stroke="#edf0f3" />
        <XAxis dataKey="name" axisLine={false} tickLine={false} tick={{ fontSize: 12 }} />
        <YAxis allowDecimals={false} axisLine={false} tickLine={false} tick={{ fontSize: 11 }} />
        <Tooltip formatter={(value) => [number(Number(value)), 'Meses observados']} labelFormatter={(value) => `${value} viajantes/mês`} />
        <Bar dataKey="value" name="Meses observados" fill="#c77d3e" radius={[7, 7, 0, 0]} isAnimationActive={false} />
      </BarChart></ResponsiveContainer>
    </div>
    <ChartData title="Meses em cada faixa de viajantes" columns={['Viajantes por mês', 'Meses observados']} rows={rows.map((row) => [row.name, row.value])} />
  </>;
}

type CapacityRow = { month: string; committed: number; simulatedCapacity: number; predicted: number | null; beds: number };
export function CapacityOccupancy({ rows }: { rows: CapacityRow[] }) {
  return <div className="capacity-outlook" role="group" aria-label="Ocupação das saídas futuras">
    <div className="capacity-outlook-heading"><div><span className="visual-eyebrow">PRÓXIMAS SAÍDAS</span><h3>Confirmados e espaço para crescer</h3></div>
      <span className="capacity-legend"><i /> Viajantes confirmados</span></div>
    {rows.map((row) => {
      const remaining = row.simulatedCapacity - row.committed;
      const maximum = Math.max(row.simulatedCapacity, row.committed, 1);
      return <div className={`capacity-month ${remaining < 0 ? 'capacity-overbooked' : ''}`} key={row.month}>
        <div className="capacity-month-label"><strong>{monthLabel(row.month)}</strong><span>{number(row.committed)} confirmados <small>/ {number(row.simulatedCapacity)} vagas de grupo</small></span></div>
        <div className="capacity-meter" role="meter" aria-label={`Viajantes confirmados em ${monthLabel(row.month)}`}
          aria-valuemin={0} aria-valuemax={maximum} aria-valuenow={row.committed}
          aria-valuetext={`${row.committed} confirmados de ${row.simulatedCapacity} vagas cadastradas`}>
          <span style={{ width: `${row.committed / maximum * 100}%` }} />
        </div>
        <div className="capacity-month-detail"><span>{row.simulatedCapacity ? percent(row.committed / row.simulatedCapacity * 100) + ' ocupadas' : 'Sem capacidade de grupo cadastrada'}</span>
          <strong>{remaining < 0 ? `${number(-remaining)} acima da capacidade` : `${number(remaining)} vagas de grupo livres na base`}</strong></div>
        {row.predicted !== null && <p className="capacity-forecast-note">Planejamento com a projeção: {number(row.beds)} viajantes.</p>}
      </div>;
    })}
  </div>;
}
