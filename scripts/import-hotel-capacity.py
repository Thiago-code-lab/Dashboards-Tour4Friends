"""Extract source values from the supplied XLSX without changing the workbook."""
from __future__ import annotations

import hashlib
import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'public/data/capacidade_hoteleira_caminhos_santiago.xlsx'
NS = {'m': 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}


def read_rows(archive: ZipFile, path: str, strings: list[str]) -> list[tuple[int, dict[str, str]]]:
    rows = []
    for row in ET.fromstring(archive.read(path)).findall('.//m:sheetData/m:row', NS):
        cells = {}
        for cell in row:
            value = cell.find('m:v', NS)
            text = value.text or '' if value is not None else ''.join(
                node.text or '' for node in cell.findall('.//m:t', NS))
            cells[re.sub(r'\d', '', cell.attrib['r'])] = strings[int(text)] if cell.attrib.get('t') == 's' else text
        rows.append((int(row.attrib['r']), cells))
    return rows


def extract() -> dict[str, object]:
    records = []
    with ZipFile(SOURCE) as archive:
        strings = [''.join(node.text or '' for node in item.findall('.//m:t', NS))
                   for item in ET.fromstring(archive.read('xl/sharedStrings.xml'))] if 'xl/sharedStrings.xml' in archive.namelist() else []
        relations = {item.attrib['Id']: item.attrib['Target'] for item in
                     ET.fromstring(archive.read('xl/_rels/workbook.xml.rels'))}
        for sheet in ET.fromstring(archive.read('xl/workbook.xml')).find('m:sheets', NS):
            target = relations[sheet.attrib['{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id']]
            path = target.lstrip('/') if target.startswith('/') else 'xl/' + target
            for row_number, row in read_rows(archive, path, strings):
                if not row.get('A', '').isdigit() or row.get('C') not in {'Portugal', 'Espanha', 'França'}:
                    continue
                score = int(row.get('E', ''))
                if score not in range(1, 6):
                    raise ValueError(f'Nota inválida: {sheet.attrib["name"]}, linha {row_number}')
                records.append({'id': f'{sheet.attrib["sheetId"]}:{row_number}', 'sheet': sheet.attrib['name'],
                                'sourceRow': row_number, 'order': int(row['A']), 'city': row['B'],
                                'country': row['C'], 'stage': row.get('D', ''), 'score': score,
                                'classification': row.get('F', ''), 'bedsEstimate': row.get('G', ''),
                                'note': row.get('H', '')})
    return {'source': SOURCE.name, 'sha256': hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
            'referenceDate': None, 'records': records}


if __name__ == '__main__':
    data = extract()
    target = ROOT / 'src/lib/hospitality/capacity-source.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps({'records': len(data['records']), 'sheets': list(dict.fromkeys(
        row['sheet'] for row in data['records']))}, ensure_ascii=True))
