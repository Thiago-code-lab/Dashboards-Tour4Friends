import { useMemo, useState } from 'react';
import { useAnalysis } from '../app/context';
import { hotelDirectory } from '../lib/relational/analytics';
import { number, percent } from '../lib/format';
import { Badge, DataTable, Panel } from './ui';

export function HotelDirectory() {
  const { data, view, filters } = useAnalysis();
  const [city, setCity] = useState('all');
  const [country, setCountry] = useState('all');
  const [category, setCategory] = useState('all');
  const [usage, setUsage] = useState<'all' | 'used' | 'available'>('all');

  const allPartners = useMemo(() => hotelDirectory(data, view, filters), [data, view, filters]);
  const customerNames = useMemo(
    () => new Map(data.customers.map((customer) => [customer.id, customer.label])),
    [data.customers],
  );

  const cities = useMemo(
    () => [...new Set(allPartners.map((row) => row.locality))].sort((a, b) => a.localeCompare(b, 'pt')),
    [allPartners],
  );
  const countries = useMemo(
    () => [...new Set(allPartners.flatMap((row) => (row.country ? [row.country] : [])))].sort(),
    [allPartners],
  );

  const rows = useMemo(
    () =>
      allPartners.filter(
        (row) =>
          (city === 'all' || row.locality === city) &&
          (country === 'all' || row.country === country) &&
          (category === 'all' || row.categoryLabel === category) &&
          (usage === 'all' || (usage === 'used' ? row.occupied : !row.occupied)),
      ),
    [allPartners, city, country, category, usage],
  );

  const fallbackCities = useMemo(() => {
    const byCity = Map.groupBy(allPartners, (row) => row.locality);
    return [...byCity.entries()]
      .filter(
        ([, list]) =>
          list.length > 0 &&
          !list.some((row) => row.categoryLabel === 'Premium') &&
          list.some((row) => row.categoryLabel === 'Conforto'),
      )
      .map(([name]) => name)
      .sort((a, b) => a.localeCompare(b, 'pt'));
  }, [allPartners]);

  return (
    <Panel
      title="Diretório completo de hotéis por localidade"
      subtitle={`${rows.length} parceiros no recorte (${allPartners.filter((row) => row.occupied).length} com reservas no período)`}
    >
      <p>Sem uso no recorte não confirma disponibilidade comercial. O pico de quartos soma todos os roteiros na mesma hospedagem e data; consulte o hotel para confirmar vagas.</p>
      <div className="hotel-query-grid">
        <label>
          Cidade
          <select aria-label="Filtrar hotel por cidade" value={city} onChange={(e) => setCity(e.target.value)}>
            <option value="all">Todas as cidades</option>
            {cities.map((item) => (
              <option key={item} value={item}>
                {item}
              </option>
            ))}
          </select>
        </label>
        <label>
          País
          <select aria-label="Filtrar hotel por país" value={country} onChange={(e) => setCountry(e.target.value)}>
            <option value="all">Todos os países</option>
            {countries.map((item) => (
              <option key={item} value={item}>
                {item}
              </option>
            ))}
          </select>
        </label>
        <label>
          Categoria
          <select aria-label="Filtrar hotel por categoria" value={category} onChange={(e) => setCategory(e.target.value)}>
            <option value="all">Todas as categorias</option>
            {['Premium', 'Conforto', 'Economica'].map((item) => (
              <option key={item} value={item}>
                {item}
              </option>
            ))}
          </select>
        </label>
        <label>
          Status de uso
          <select
            aria-label="Filtrar hotel por status de uso"
            value={usage}
            onChange={(e) => setUsage(e.target.value as 'all' | 'used' | 'available')}
          >
            <option value="all">Todos</option>
            <option value="used">Com reservas no período</option>
            <option value="available">Sem uso T4F no recorte</option>
          </select>
        </label>
      </div>

      {fallbackCities.length > 0 && (
        <p className="notice" role="status">
          Fallback automático de categoria: {fallbackCities.length} localidades sem hotel Premium cadastrado ({fallbackCities.slice(0, 6).join(', ')}
          {fallbackCities.length > 6 ? '…' : ''}) utilizam parceiros Conforto quando solicitadas em Premium.
        </p>
      )}

      <DataTable
        rows={rows}
        rowKey={(row) => row.id}
        label="Hotéis parceiros"
        searchText={(row) => `${row.sourceId ?? row.id} ${row.name} ${row.locality} ${row.country ?? ''} ${row.categoryLabel}`}
        columns={[
          {
            key: 'code',
            label: 'Código',
            value: (row) => row.sourceId ?? row.id,
          },
          {
            key: 'name',
            label: 'Nome do hotel',
            value: (row) => row.name,
            render: (row) => <strong>{row.name}</strong>,
          },
          {
            key: 'place',
            label: 'Cidade / País',
            value: (row) => `${row.locality}${row.country ? ` · ${row.country}` : ''}`,
          },
          {
            key: 'category',
            label: 'Categoria',
            value: (row) => row.categoryLabel,
            render: (row) => (
              <span className="flex flex-wrap items-center gap-1">
                <Badge>{row.categoryLabel}</Badge>
                {row.fallback && <Badge tone="amber">Fallback Conforto</Badge>}
              </span>
            ),
          },
          {
            key: 'rooms',
            label: 'Quartos',
            align: 'right',
            value: (row) => row.rooms ?? null,
            render: (row) => (row.rooms != null ? number(row.rooms) : '—'),
          },
          {
            key: 'routes',
            label: 'Roteiros atendidos',
            value: (row) => (row.routes.length ? row.routes.join(', ') : '—'),
          },
          {
            key: 'nights',
            label: 'Noites / Vagas contratadas',
            value: (row) => row.committed,
            render: (row) =>
              row.occupied ? `${row.nights} noites · ${row.committed}/${row.contracted} vagas` : 'Sem uso T4F no recorte',
          },
          {
            key: 'occupancy',
            label: 'Pico de quartos T4F (%)',
            align: 'right',
            value: (row) => row.occupancy,
            render: (row) => (row.occupancy != null ? percent(row.occupancy) : '—'),
          },
          {
            key: 'clients',
            label: 'Clientes hospedados',
            value: (row) => row.clients.length,
            render: (row) => {
              if (!row.clients.length) return '0';
              const names = row.clients.map((id) => customerNames.get(id) ?? id);
              return (
                <span title={names.join(', ')}>
                  {row.clients.length} ({names.slice(0, 2).join(', ')}
                  {names.length > 2 ? ` +${names.length - 2}` : ''})
                </span>
              );
            },
          },
        ]}
      />
    </Panel>
  );
}
