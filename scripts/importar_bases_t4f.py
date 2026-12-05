"""Extract the 17 supplied SQL/XLSX tables; normalize with the same code as browser uploads."""
from __future__ import annotations

import argparse
import json
import re
import sqlite3
import subprocess
from datetime import date, datetime
from hashlib import sha256
from pathlib import Path
from typing import Any

import openpyxl

ROOT = Path(__file__).resolve().parents[1]
TABLES = ('cliente', 'grupo', 'cidade', 'categoria', 'roteiro', 'preco_roteiro',
          'roteiro_etapa', 'parceiro', 'roteiro_parceiro', 'saida', 'lead', 'reserva',
          'reserva_viajante', 'pagamento', 'custo_saida', 'hospedagem_saida', 'pesquisa')


def value_text(value: Any) -> str:
    if value is None:
        return ''
    if isinstance(value, (datetime, date)):
        return value.isoformat()[:10]
    return str(value)


def read_workbook(path: Path) -> dict[str, list[dict[str, str]]]:
    result = {}
    workbook = openpyxl.load_workbook(path, data_only=True, read_only=True)
    try:
        for sheet in workbook:
            name = re.sub(r'^\d+_', '', sheet.title).lower()
            if name not in TABLES:
                continue
            rows = iter(sheet.values)
            headers = [value_text(cell).strip() for cell in next(rows)]
            result[name] = [dict(zip(headers, map(value_text, row), strict=True))
                            for row in rows if row[0] is not None]
    finally:
        workbook.close()
    return result


def read_sql(path: Path) -> tuple[dict[str, list[dict[str, str]]], list[str]]:
    text = path.read_text(encoding='utf-8-sig')
    result: dict[str, list[dict[str, str]]] = {}
    pending = ''
    with sqlite3.connect(':memory:') as database:
        for line in text.splitlines(keepends=True):
            if not pending and not re.match(r'^INSERT\s+INTO\s+', line, re.I):
                continue
            pending += line
            if not sqlite3.complete_statement(pending):
                continue
            match = re.fullmatch(r'INSERT\s+INTO\s+(\w+)\s*\(([^)]+)\)\s*VALUES\s*(.+);\s*', pending, re.I | re.S)
            if not match or match[1].lower() not in TABLES:
                raise ValueError('INSERT não suportado; nenhum SQL arbitrário é executado.')
            name, columns = match[1].lower(), [part.strip() for part in match[2].split(',')]
            if any(not re.fullmatch(r'[a-z_][a-z_0-9]*', column) for column in columns):
                raise ValueError(f'Coluna SQL inválida: {name}')
            database.execute(f'CREATE TABLE IF NOT EXISTS "{name}" ({",".join(columns)})')
            database.execute(pending)
            result[name] = [dict(zip(columns, map(value_text, row), strict=True))
                            for row in database.execute(f'SELECT * FROM "{name}"')]
            pending = ''
    if pending:
        raise ValueError('INSERT incompleto na fonte SQL.')
    return result, re.findall(r'CREATE OR REPLACE VIEW\s+(\w+)', text, re.I)


def export_source(path: Path, key: str) -> None:
    tables, views = read_sql(path) if path.suffix.lower() == '.sql' else (read_workbook(path), [])
    if set(tables) != set(TABLES):
        raise ValueError(f'Abas/tabelas ausentes: {set(TABLES) - set(tables)}')
    # Customer phone numbers are not needed by the public dashboard.
    for customer in tables['cliente']:
        customer.pop('telefone', None)
    target = ROOT / f'public/data/{key}.tables.json'
    payload = {'source': key, 'filename': path.name, 'sha256': sha256(path.read_bytes()).hexdigest(),
               'views': views, 'tables': tables}
    target.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding='utf-8')
    subprocess.run(['node', '--import', 'tsx', 'scripts/ingest-relational.ts', str(target),
                    str(ROOT / f'public/data/{key}.json')], cwd=ROOT, check=True)
    print(f'{key}: {len(tables["cliente"])} clientes, {len(tables["parceiro"])} parceiros; 17 tabelas.')


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--sql', type=Path, required=True)
    parser.add_argument('--xlsx', type=Path, required=True)
    args = parser.parse_args()
    export_source(args.sql, 'operacional-2027')
    export_source(correct_historical_workbook(args.xlsx), 'historica-2026')


def correct_historical_workbook(source: Path) -> Path:
    """Reconcile the approved SJPP correction against the 41 nights already recorded."""
    workbook = openpyxl.load_workbook(source)
    stages = list(workbook['07_ROTEIRO_ETAPA'].values)
    headers = list(stages[0])
    rows = [dict(zip(headers, row, strict=True)) for row in stages[1:] if row[0] == 'ROT-001']
    nights = sum(int(row['noites']) for row in rows)
    days = {day for row in rows for day in range(int(row['dia_inicio_etapa']), int(row['dia_inicio_etapa']) + int(row['noites']))}
    if days != set(range(1, nights + 1)):
        raise ValueError('O calendário SJPP tem lacunas ou sobreposições; correção automática recusada.')
    sheet = workbook['05_ROTEIRO']
    columns = {cell.value: cell.column for cell in sheet[1]}
    corrections = []
    for row in sheet.iter_rows(min_row=2):
        if row[columns['codigo_roteiro'] - 1].value != 'ROT-001':
            continue
        for field, value in [('numero_dias', nights + 1), ('dias_caminhada', sum(item['tipo_etapa'] == 'caminhada' for item in rows))]:
            cell = row[columns[field] - 1]
            if cell.value != value:
                corrections.append({'roteiro': 'ROT-001', 'campo': field, 'original': cell.value, 'corrigido': value})
                cell.value = value
    target = ROOT / 'data/banco_dados_3fn_v5_tour4friends_corrigido.xlsx'
    target.parent.mkdir(parents=True, exist_ok=True)
    workbook.save(target)
    workbook.close()
    target.with_suffix('.correcoes.json').write_text(json.dumps(corrections, ensure_ascii=False, indent=2), encoding='utf-8')
    return target


if __name__ == '__main__':
    main()
