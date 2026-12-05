"""Collect public business details from the official Portuguese tourism register.

The checked-in normalized snapshot lets the workbook generator run offline.
No personal proprietor/director identifiers are retained.
"""
from __future__ import annotations

import json
import re
import unicodedata
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from pathlib import Path
from urllib.parse import urljoin

import httpx
from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parents[1]
URL = 'https://rnt.turismodeportugal.pt/RNT/Pesquisa_ET.aspx'
CACHE = ROOT / 'tmp/registry/rnet'
TOWNS = ['Lisboa', 'Santarém', 'Tomar', 'Coimbra', 'Águeda', 'Porto',
         'Póvoa de Varzim', 'Barcelos', 'Ponte de Lima', 'Paredes de Coura',
         'Valença', 'Vila do Conde', 'Esposende', 'Viana do Castelo', 'Caminha']


def normalize(value: str) -> str:
    return ''.join(c for c in unicodedata.normalize('NFD', value.lower())
                   if not unicodedata.combining(c))


def form_values(soup: BeautifulSoup) -> dict[str, str]:
    values = {e['name']: e.get('value', '') for e in soup.select(
        'input[type=hidden][name],input[type=text][name],input[type=radio][checked][name]')}
    for select in soup.select('select[name]'):
        option = select.select_one('option[selected]') or select.select_one('option')
        values[select['name']] = option.get('value', '') if option else ''
    return values


def search(town: str) -> list[str]:
    cache = CACHE / f'{normalize(town).replace(" ", "-")}.json'
    if cache.exists():
        return json.loads(cache.read_text(encoding='utf-8'))
    with httpx.Client(timeout=45, follow_redirects=True) as client:
        response = client.get(URL)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        option = next((o for o in soup.select('select[name$=wt242] option')
                       if normalize(o.get_text(strip=True).rstrip(' *')) == normalize(town)), None)
        if option is None:
            raise ValueError(f'Município ausente no formulário oficial: {town}')
        values = form_values(soup)
        values['RichWidgets_wt104$block$wtMainContent$wt242'] = option['value']
        values['RichWidgets_wt104$block$wtMainContent$wt201'] = 'Pesquisar'
        response = client.post(URL, data=values)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        links = [urljoin(URL, a['href']) for a in soup.select('a[href^="RNET.aspx?nr="]')]
        cache.write_text(json.dumps(links), encoding='utf-8')
        return links


def detail(url: str) -> dict[str, str | int] | None:
    code = url.rsplit('=', 1)[-1]
    cache = CACHE / f'{code}.html'
    if not cache.exists():
        response = httpx.get(url, timeout=45, follow_redirects=True)
        response.raise_for_status()
        cache.write_text(response.text, encoding='utf-8')
    soup = BeautifulSoup(cache.read_text(encoding='utf-8'), 'html.parser')
    if 'classificado em projeto' in normalize(soup.get_text(' ', strip=True)):
        return None
    fields = {}
    for row in soup.select('tr'):
        cells = row.find_all('td', recursive=False)
        if len(cells) == 2 and 'ShowRecord_Caption' in cells[0].get('class', []):
            fields[cells[0].get_text(' ', strip=True)] = cells[1]
    if not all(key in fields for key in ['Nome', 'Tipologia', 'Localização']):
        return None
    kind = fields['Tipologia'].get_text(' ', strip=True)
    if not any(token in normalize(kind) for token in ['hotel', 'pousada', 'casas de campo', 'habitacao', 'agro-turismo']):
        return None
    return business_record(url, code, soup, fields, kind)


def business_record(url: str, code: str, soup: BeautifulSoup,
                    fields: dict[str, BeautifulSoup], kind: str) -> dict[str, str | int] | None:
    rooms = None
    for table in soup.select('table'):
        if 'Unidades de Alojamento' not in table.get_text():
            continue
        cells = table.select('tr')[-1].find_all('td', recursive=False)
        if len(cells) == 6 and cells[4].get_text(strip=True).isdigit():
            rooms = int(cells[4].get_text(strip=True))
            break
    if not rooms:
        return None
    contact = fields.get('Contactos')
    text = contact.get_text(' ', strip=True) if contact else ''
    phone = re.search(r'(?<!\d)(?:\+351\s*)?([29]\d{8})(?!\d)', text)
    email = re.search(r'[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}', text)
    website = next((a['href'] for a in contact.select('a[href]')
                    if re.match(r'https?://[^/\s]+\.', a['href'])), '') if contact else ''
    location = fields['Localização'].get_text(' | ', strip=True).split('ERT/DRT:')[0].strip(' |')
    stars = len(soup.select('div[id$=wtClassificacao] .fa-star'))
    return {'registry': f'RNET-{code}', 'name': fields['Nome'].get_text(' ', strip=True),
            'kind': kind, 'classification': f'{stars} estrelas' if stars else 'Sem estrelas publicadas',
            'rooms': rooms, 'room_basis': 'Publicado: total de quartos e suites no RNET',
            'phone': f'+351 {phone[1]}' if phone else '', 'email': email[0] if email else '',
            'website': website, 'address': location, 'source': url,
            'retrieved': date.today().isoformat()}


def main() -> None:
    CACHE.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=3) as pool:
        urls = sorted({url for group in pool.map(search, TOWNS) for url in group})
        records = [record for record in pool.map(detail, urls) if record]
    target = ROOT / 'data/sources/rnet-verificado.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(records, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(f'{len(records)} registros oficiais com capacidade publicada; {target.name}')


if __name__ == '__main__':
    main()
