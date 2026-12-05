import { useRef, useState } from 'react';
import { useApp } from '../app/context';
import { readRelationalWorkbook } from '../lib/relational/upload';

export function SourcePicker() {
  const { source, chooseSource, importRelationalData, data } = useApp();
  const [error,setError] = useState('');
  const [busy,setBusy] = useState(false);
  const input = useRef<HTMLInputElement>(null);
  async function importFile(file: File | undefined) {
    if (!file) return;
    setBusy(true); setError('');
    try { importRelationalData(await readRelationalWorkbook(file)); }
    catch (cause) { setError(cause instanceof Error ? cause.message : 'Não foi possível importar a planilha. A base anterior foi preservada.'); }
    finally { setBusy(false); if (input.current) input.current.value = ''; }
  }
  return <div className="source-picker">
    <label>Base de dados<select aria-label="Selecionar base de dados" disabled={busy} value={source}
      onChange={(event) => { chooseSource(event.target.value as 'operacional-2027' | 'historica-2026'); setError(''); }}>
      <option value="operacional-2027">Base Operacional 2027 (SQL)</option>
      <option value="historica-2026">Base Histórica 2026 (XLSX)</option>
      {source === 'importada' && <option value="importada">Planilha importada nesta sessão</option>}
    </select></label>
    <button className="button small" disabled={busy} onClick={() => input.current?.click()}>{busy ? 'Validando planilha…' : 'Importar base XLSX'}</button>
    <input hidden type="file" accept=".xlsx" aria-label="Arquivo XLSX da base relacional" ref={input}
      onChange={(event) => void importFile(event.target.files?.[0])} />
    {data && <span>{data.customers.length} clientes · {data.partners.length} hotéis · {data.cities?.length ?? '—'} cidades</span>}
    {error && <p role="alert" className="notice error-notice">{error}</p>}
    {source === 'importada' && <p role="status">Dados validados em memória. O arquivo não é enviado; recarregar retorna à base selecionada anteriormente.</p>}
  </div>;
}
