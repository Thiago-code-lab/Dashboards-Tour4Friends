import { useApp } from '../app/context';
import type { DemoSource } from '../lib/data-source';

export function DataSourceControl() {
  const { mode, data, demoSource, chooseDemoSource } = useApp();
  if (mode !== 'demo') return null;
  return (
    <section
      aria-label="Fonte dos indicadores"
      className="mt-3 rounded-lg border border-slate-200 bg-white p-4"
    >
      <div className="flex flex-wrap items-end justify-between gap-3">
        <label className="flex min-w-0 flex-col gap-1 text-sm font-medium">
          Base dos painéis
          <select
            aria-label="Base dos painéis"
            value={demoSource}
            onChange={(event) => chooseDemoSource(event.target.value as DemoSource)}
          >
            <option value="relational-2027">Base relacional 2027 · EUR</option>
            <option value="historical">Histórico demonstrativo 2024–2026 · BRL</option>
          </select>
        </label>
        {data?.metadata.profile === 'relational_2027' && (
          <a
            className="button small"
            href={`${import.meta.env.BASE_URL}downloads/tour4friends_csv_sql_2027.zip`}
            download
          >
            Baixar CSV e SQL
          </a>
        )}
      </div>
      {data?.metadata.profile === 'relational_2027' && (
        <div className="mt-3 space-y-2 text-sm text-slate-700">
          <p>
            Base fictícia das 17 tabelas · 20 reservas · valores em euros · cenário de 24/10/2027.
          </p>
          <p>Lisboa sem dados completos. Previsão indisponível por histórico insuficiente.</p>
          <details>
            <summary className="cursor-pointer font-medium">Fontes e limites desta base</summary>
            <ul className="mt-2 list-disc space-y-2 pl-5">
              {data.metadata.notes?.map((note) => (
                <li key={note}>{note}</li>
              ))}
            </ul>
          </details>
        </div>
      )}
    </section>
  );
}
