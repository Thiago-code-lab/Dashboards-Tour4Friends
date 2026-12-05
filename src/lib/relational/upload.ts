import { z } from 'zod';
import { buildRelationalDataset, tableNames } from './ingest';
import type { RelationalRow } from './ingest';

export async function readRelationalWorkbook(file: File) {
  if (!file.name.toLowerCase().endsWith('.xlsx') || file.size > 8 * 1024 * 1024)
    throw new Error('Selecione uma planilha XLSX com até 8 MB.');
  const { default: readExcelFile } = await import('read-excel-file/browser');
  const sheets = await readExcelFile(file);
  const tables: Record<string, RelationalRow[]> = {};
  for (const { sheet: name, data: rows } of sheets) {
    const table = name.replace(/^\d+_/,'').toLowerCase();
    if (!(tableNames as readonly string[]).includes(table)) continue;
    if (rows.length > 30001) throw new Error(`${name}: limite de 30.000 linhas excedido.`);
    const headers = rows[0]?.map((value) => String(value ?? '').trim());
    if (!headers || new Set(headers).size !== headers.length) throw new Error(`${name}: cabeçalho inválido.`);
    tables[table] = rows.slice(1).filter((row) => row[0] != null).map((row) =>
      Object.fromEntries(headers.map((header,index) => [header,
        row[index] instanceof Date ? row[index].toISOString().slice(0,10) : String(row[index] ?? '')])));
  }
  const year = Object.values(tables.saida ?? {}).some((row) => row.data_inicio.startsWith('2026')) ? '2026' : '2027';
  const hash = await crypto.subtle.digest('SHA-256', await file.arrayBuffer());
  const sha256 = [...new Uint8Array(hash)].map((value) => value.toString(16).padStart(2,'0')).join('');
  return buildRelationalDataset({ source: `importada-${year}`, filename: z.string().max(180).parse(file.name),
    sha256, views: [], tables });
}
