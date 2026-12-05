"""Exporta pesquisa rastreável de alojamentos a partir de snapshots oficiais.

Não completa metas com nomes inventados. A cobertura parcial é publicada junto
com os dados. O SQL é aditivo: não remapeia hospedagens históricas sem evidência.
"""
from __future__ import annotations
import csv
import json
import re
from pathlib import Path
from typing import Any
import openpyxl
from openpyxl.styles import Alignment, Font, PatternFill
from openpyxl.utils import get_column_letter
from fontes_alojamentos import SOURCES, assign_city, category, centers, normalize
ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / 'data'
BASE_CSV_DIR = ROOT / 'public/data/base-2027'

LARGE_CITIES = {
    'CID-001', 'CID-002', 'CID-005', 'CID-009', 'CID-014', 'CID-022', 'CID-024',
    'CID-031', 'CID-036', 'CID-037', 'CID-040', 'CID-042', 'CID-044', 'CID-046',
    'CID-048', 'CID-051', 'CID-056', 'CID-060', 'CID-061', 'CID-062',
}

FRENCH_ORDER = [f'CID-{i:03d}' for i in range(1, 37)]
PORTUGUESE_ORDER = [
    'CID-037', 'CID-038', 'CID-039', 'CID-040', 'CID-041', 'CID-042',
    'CID-043', 'CID-044', 'CID-045', 'CID-046', 'CID-047', 'CID-048', 'CID-062',
    'CID-054', 'CID-055', 'CID-056', 'CID-057', 'CID-058', 'CID-059', 'CID-060', 'CID-061',
    'CID-049', 'CID-050', 'CID-051', 'CID-052', 'CID-053', 'CID-036',
]

PORTUGUESE_RAMAL = {
    **{c: 'Português - Trecho Lisboa' for c in ['CID-037', 'CID-038', 'CID-039', 'CID-040', 'CID-041', 'CID-042']},
    **{c: 'Português - Central' for c in ['CID-043', 'CID-044', 'CID-045', 'CID-046', 'CID-047', 'CID-048', 'CID-062', 'CID-049']},
    **{c: 'Português - Costa' for c in ['CID-054', 'CID-055', 'CID-056', 'CID-057', 'CID-058', 'CID-059', 'CID-060', 'CID-061']},
    **{c: 'Português - Tronco Comum Galícia' for c in ['CID-050', 'CID-051', 'CID-052', 'CID-053', 'CID-036']},
}


def csv_rows(name: str) -> list[dict[str, str]]:
    with (BASE_CSV_DIR / name).open(encoding='utf-8-sig', newline='') as handle:
        return list(csv.DictReader(handle, delimiter=';'))


def source_records() -> list[dict[str, Any]]:
    return [record for name in ['espanha-verificado.json', 'rnet-verificado.json']
            for record in json.loads((SOURCES / name).read_text(encoding='utf-8'))]


def output_row(record: dict[str, Any], code: str, city: dict[str, str], km: float | None) -> dict[str, Any]:
    phone_match = re.search(r'(?<!\d)(?:\+?(?:34|351)\s*)?([269][\d ]{7,12})(?!\d)', record['phone'])
    phone = re.sub(r'\D', '', phone_match[1]) if phone_match else ''
    phone = phone if len(phone) == 9 else ''
    if phone and not phone.startswith('+'):
        phone = ('+351 ' if city['pais'] == 'Portugal' else '+34 ') + phone
    website = record['website']
    if website and not website.startswith(('http://', 'https://')):
        website = 'https://' + website
    notes = ['Categoria operacional por estrelas; confirmar banheiro privativo e café da manhã. Bagagem e bicicletas não verificados.']
    if km is not None:
        notes.append(f'{km:.2f} km em linha reta ao centro aproximado; trajeto ao Caminho ainda não validado.')
    else:
        notes.append('Localidade confirmada no endereço; distância ao traçado não medida.')
    if record.get('email_restricted'):
        notes.append('E-mail REAT não coletado: fonte proíbe uso comercial; pesquisar contato no site do hotel.')
    return {'codigo_parceiro': code, 'codigo_cidade': city['codigo_cidade'], 'cidade': city['nome'],
        'pais': city['pais'], 'porte_cidade': 'Grande' if city['codigo_cidade'] in LARGE_CITIES else 'Pequena',
        'nome_hotel': record['name'], 'codigo_categoria': category(record), 'numero_quartos': record['rooms'],
        'email': record['email'] or 'não divulgado', 'site': website or 'não divulgado',
        'telefone': phone or 'não divulgado', 'endereco': record['address'], 'observacoes': ' '.join(notes),
        'fonte_url': record['source'], 'registro_oficial': record['registry'], 'base_quartos': record['room_basis'],
        'classificacao_fonte': record['classification'], 'data_consulta': record['retrieved'],
        'distancia_centro_km': round(km, 2) if km is not None else ''}


def verified_partners(cities: dict[str, dict[str, str]]) -> dict[str, list[dict[str, Any]]]:
    groups: dict[str, list[tuple[dict[str, Any], float | None]]] = {cid: [] for cid in cities}
    seen = set()
    physical_names = set()
    points = centers()
    for record in source_records():
        assigned = assign_city(record, cities, points)
        if not assigned or record['registry'] in seen:
            continue
        if not record['name'] or record['rooms'] <= 0 or not record['source'].startswith('https://'):
            raise ValueError(f'Registro inválido: {record["registry"]}')
        cid, km = assigned
        identity = (cid, normalize(record['name']))
        if identity in physical_names:
            continue
        physical_names.add(identity)
        seen.add(record['registry'])
        groups[cid].append((record, km))
    identity_file = SOURCES / 'alojamentos-ids.json'
    identities = json.loads(identity_file.read_text(encoding='utf-8')) if identity_file.exists() else {}
    result = {}
    for cid, records in sorted(groups.items()):
        records.sort(key=lambda pair: (pair[0]['room_basis'].startswith('Estimado'), pair[1] or 0, pair[0]['registry']))
        selected = records[:20 if cid in LARGE_CITIES else 8]
        result[cid] = []
        for record, km in selected:
            if record['registry'] not in identities:
                identities[record['registry']] = f'PAR-{1001 + len(identities):04d}'
            result[cid].append(output_row(record, identities[record['registry']], cities[cid], km))
    identity_file.write_text(json.dumps(identities, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    return result


def build_all() -> None:
    cities = {row['codigo_cidade']: row for row in csv_rows('cidade.csv')}
    partners = verified_partners(cities)
    paths = []
    for order, french in [(FRENCH_ORDER, True), (PORTUGUESE_ORDER, False)]:
        paths.append([{**row, 'ordem_etapa': index, 'ramal': 'Francês Completo' if french else PORTUGUESE_RAMAL[cid]}
                      for index, cid in enumerate(order, 1) for row in partners[cid]])
    write_xlsx(*paths, cities)
    write_csv(*paths)
    routes: dict[str, set[str]] = {cid: set() for cid in cities}
    for stage in csv_rows('roteiro_etapa.csv'):
        routes[stage['codigo_cidade']].add(stage['codigo_roteiro'])
    write_sql(partners, routes)
    coverage = [{'codigo_cidade': cid, 'cidade': city['nome'], 'verificados': len(partners[cid]),
                 'meta': 15 if cid in LARGE_CITIES else 8} for cid, city in cities.items()]
    report = {'status': 'pesquisa_parcial', 'hoteis': sum(map(len, partners.values())), 'cobertura': coverage,
              'pendencias': [r for r in coverage if r['verificados'] < r['meta']],
              'limites': ['Sem garantia de café da manhã, banheiro privativo ou disponibilidade.',
                         'Distâncias geodésicas não confirmam acesso ao traçado oficial.',
                         'Quartos estimados por vagas/2 são sinalizados individualmente.',
                         'Registros sem site do hotel ainda exigem pesquisa do contato comercial.']}
    (DATA_DIR / 'alojamentos_reais_cobertura.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(f"{report['hoteis']} hotéis com fonte; {len(report['pendencias'])}/62 cidades abaixo da meta. Pesquisa parcial, sem preenchimento fictício.")

COLUMNS = [
    'codigo_parceiro', 'ordem_etapa', 'ramal', 'codigo_cidade', 'cidade', 'pais',
    'porte_cidade', 'nome_hotel', 'codigo_categoria', 'numero_quartos',
    'email', 'site', 'telefone', 'endereco', 'observacoes',
    'fonte_url', 'registro_oficial', 'base_quartos', 'classificacao_fonte', 'data_consulta', 'distancia_centro_km',
]

CAT_FILLS = {
    'Premium': PatternFill('solid', fgColor='FEF3C7'),
    'Conforto': PatternFill('solid', fgColor='E0F2FE'),
    'Economica': PatternFill('solid', fgColor='ECFDF5'),
}


def write_sheet(ws: Any, rows: list[dict[str, Any]]) -> None:
    ws.append(COLUMNS)
    header_fill = PatternFill('solid', fgColor='0F2537')
    header_font = Font(bold=True, color='FFFFFF')
    for col_idx in range(1, len(COLUMNS) + 1):
        cell = ws.cell(1, col_idx)
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')

    for r in rows:
        ws.append([r[c] for c in COLUMNS])
        fill = CAT_FILLS.get(r['codigo_categoria'])
        if fill:
            ws.cell(ws.max_row, 9).fill = fill

    ws.freeze_panes = 'I2'
    ws.auto_filter.ref = f'A1:{get_column_letter(len(COLUMNS))}{ws.max_row}'
    widths = [16, 12, 28, 14, 24, 12, 14, 38, 16, 14, 26, 32, 18, 38, 64, 64, 24, 52, 28, 16, 24]
    for i, w in enumerate(widths, start=1):
        ws.column_dimensions[get_column_letter(i)].width = w


def write_xlsx(frances_rows: list[dict[str, Any]], portugues_rows: list[dict[str, Any]], cidades: dict[str, dict[str, str]]) -> None:
    wb = openpyxl.Workbook()
    ws1 = wb.active
    ws1.title = 'Caminho_Frances'
    write_sheet(ws1, frances_rows)

    ws2 = wb.create_sheet('Caminho_Portugues')
    write_sheet(ws2, portugues_rows)

    ws3 = wb.create_sheet('Resumo_Capacidade')
    ws3.append(['PESQUISA PARCIAL — metas e contatos ainda incompletos; quartos estimados não confirmam disponibilidade.'])
    ws3.merge_cells('A1:K1')
    ws3.row_dimensions[1].height = 34
    ws3.cell(1, 1).alignment = Alignment(wrap_text=True)
    ws3.append([
        'Caminho', 'codigo_cidade', 'Cidade', 'Porte',
        'Total Hotéis', 'Total Quartos', 'Premium', 'Conforto', 'Economica', 'Meta mínima', 'Cobertura',
    ])
    header_fill = PatternFill('solid', fgColor='0F2537')
    header_font = Font(bold=True, color='FFFFFF')
    for col_idx in range(1, 12):
        cell = ws3.cell(2, col_idx)
        cell.fill = header_fill
        cell.font = header_font

    for label, sheet_name, order in [
        ('Caminho Francês', 'Caminho_Frances', FRENCH_ORDER),
        ('Caminho Português', 'Caminho_Portugues', PORTUGUESE_ORDER),
    ]:
        for cid in order:
            c = cidades[cid]
            porte = 'Grande' if cid in LARGE_CITIES else 'Pequena'
            row_idx = ws3.max_row + 1
            ws3.append([
                label,
                cid,
                c['nome'],
                porte,
                f"=COUNTIFS({sheet_name}!$D$2:$D$2000, B{row_idx})",
                f"=SUMIFS({sheet_name}!$J$2:$J$2000, {sheet_name}!$D$2:$D$2000, B{row_idx})",
                f"=COUNTIFS({sheet_name}!$D$2:$D$2000, B{row_idx}, {sheet_name}!$I$2:$I$2000, \"Premium\")",
                f"=COUNTIFS({sheet_name}!$D$2:$D$2000, B{row_idx}, {sheet_name}!$I$2:$I$2000, \"Conforto\")",
                f"=COUNTIFS({sheet_name}!$D$2:$D$2000, B{row_idx}, {sheet_name}!$I$2:$I$2000, \"Economica\")",
                15 if cid in LARGE_CITIES else 8,
                f'=IF(E{row_idx}>=J{row_idx},"Meta quantitativa atingida","Pesquisa pendente")',
            ])

    ws3.freeze_panes = 'D3'
    ws3.auto_filter.ref = f'A2:K{ws3.max_row}'
    for i, w in enumerate([25, 14, 28, 12, 14, 14, 12, 12, 12, 16, 28], start=1):
        ws3.column_dimensions[get_column_letter(i)].width = w

    wb.save(DATA_DIR / 'alojamentos_reais_caminhos_santiago.xlsx')


def write_csv(frances_rows: list[dict[str, Any]], portugues_rows: list[dict[str, Any]]) -> None:
    seen = set()
    all_rows = []
    for r in frances_rows + portugues_rows:
        if r['codigo_parceiro'] in seen:
            continue
        seen.add(r['codigo_parceiro'])
        all_rows.append(r)

    with (DATA_DIR / 'alojamentos_reais_tour4friends.csv').open('w', encoding='utf-8-sig', newline='') as fh:
        writer = csv.DictWriter(fh, fieldnames=COLUMNS, delimiter=';')
        writer.writeheader()
        writer.writerows(all_rows)


def sql_str(value: str) -> str:
    return "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"


def write_sql(partners: dict[str, list[dict[str, Any]]], city_routes: dict[str, set[str]]) -> None:
    lines = ['-- Pesquisa parcial. Seed ADITIVO e idempotente; não remapeia reservas históricas.',
             '-- FKs permanecem ativas. Não remove SIM sem mapeamento validado das hospedagens.',
             '-- Quartos estimados e categorias precisam de confirmação comercial.', 'START TRANSACTION;']
    for row in (row for group in partners.values() for row in group):
        code, name, cid, cat = [sql_str(str(row[key])) for key in ['codigo_parceiro', 'nome_hotel', 'codigo_cidade', 'codigo_categoria']]
        match = f'nome={name} AND codigo_cidade={cid}'
        lines.extend(['INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)',
            f'SELECT {code},{name},{cid},{row["numero_quartos"]},{cat}',
            f'WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro={code} OR ({match}));'])
        for route in sorted(city_routes.get(row['codigo_cidade'], set())):
            lines.extend(['INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)',
                f'SELECT {sql_str(route)},p.codigo_parceiro FROM parceiro p WHERE {match}',
                f'AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro={sql_str(route)} AND rp.codigo_parceiro=p.codigo_parceiro);'])
    (DATA_DIR / 'alojamentos_reais_seed_mysql.sql').write_text('\n'.join(lines + ['COMMIT;', '']), encoding='utf-8')


if __name__ == '__main__':
    build_all()
