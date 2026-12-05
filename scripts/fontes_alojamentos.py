"""Official source snapshots and geographic matching for hotel research."""
from __future__ import annotations

import csv
import io
import json
import math
import re
import unicodedata
from datetime import date
from pathlib import Path
from typing import Any

import httpx

ROOT = Path(__file__).resolve().parents[1]
SOURCES = ROOT / 'data/sources'
GALICIA = 'https://descargascdn.xunta.gal/interno/smarxa/reat_directorio-alojamientos_esp.csv'
CASTILLA = 'https://datosabiertos.jcyl.es/web/jcyl/risp/es/turismo/alojamientos_hoteleros/1284211831639.csv'


def normalize(value: str) -> str:
    return ''.join(c for c in unicodedata.normalize('NFD', value.casefold())
                   if not unicodedata.combining(c)).strip()


def numeric(value: str) -> float | None:
    try:
        result = float(value.replace(',', '.'))
        return result if math.isfinite(result) else None
    except (ValueError, AttributeError):
        return None


def distance(a: tuple[float, float], b: tuple[float, float]) -> float:
    lat1, lat2 = math.radians(a[0]), math.radians(b[0])
    delta = math.sin((lat2-lat1)/2)**2 + math.cos(lat1)*math.cos(lat2)*math.sin(math.radians(b[1]-a[1])/2)**2
    return 6371 * 2 * math.asin(math.sqrt(min(1, delta)))


def centers() -> dict[str, tuple[float, float]]:
    text = (ROOT / 'src/lib/route-map.ts').read_text(encoding='utf-8').split('const centers:', 1)[1].split('];', 1)[0]
    pairs = re.findall(r'\[(-?\d+\.\d+),\s*(-?\d+\.\d+)\]', text)
    if len(pairs) != 62:
        raise ValueError('Esperadas 62 coordenadas de referência.')
    return {f'CID-{index:03d}': (float(lat), float(lon)) for index, (lat, lon) in enumerate(pairs, 1)}


def spanish_record(row: dict[str, str], galicia: bool) -> dict[str, Any] | None:
    kind = row.get('tipo' if galicia else 'Tipo', '')
    if not any(token in normalize(kind) for token in ['hotel', 'hostal', 'pension', 'turismo rural']):
        return None
    rooms = numeric(row.get('habitaciones', '')) if galicia else None
    beds = numeric(row.get('plazas' if galicia else 'Plazas', ''))
    if not rooms and not beds:
        return None
    published = bool(rooms and rooms > 0)
    return {'registry': ('REAT-' if galicia else 'CYL-') + row['signatura' if galicia else 'N.Registro'],
            'name': row['denominacion' if galicia else 'Nombre'].strip(), 'kind': kind,
            'classification': row.get('categoria' if galicia else 'Categoría', ''),
            'rooms': int(rooms) if published else math.ceil(beds / 2),
            'room_basis': 'Publicado no registro' if published else 'Estimado: teto de vagas/2; não confirma quartos reais',
            'phone': row.get('telefono' if galicia else 'Teléfono 1', '').strip(),
            'email': '' if galicia else row.get('Email', '').strip(),
            'website': '' if galicia else row.get('web', '').strip(),
            'address': ', '.join(filter(None, [row.get('direccion' if galicia else 'Dirección', ''),
                row.get('codigo_postal' if galicia else 'C.Postal', ''),
                row.get('lugar' if galicia else 'Localidad', ''), row.get('municipio' if galicia else 'Municipio', '')])),
            'lat': numeric(row.get('latitud' if galicia else 'GPS.Latitud', '')),
            'lon': numeric(row.get('longitud' if galicia else 'GPS.Longitud', '')),
            'source': GALICIA if galicia else CASTILLA, 'retrieved': date.today().isoformat(),
            'email_restricted': galicia}


def refresh_spain() -> None:
    records = []
    points = centers()
    for url, galicia in [(GALICIA, True), (CASTILLA, False)]:
        response = httpx.get(url, timeout=90, follow_redirects=True)
        response.raise_for_status()
        text = response.content.decode('utf-8-sig' if galicia else 'latin1')
        if galicia:
            text = text[text.index('"signatura"'):]
        for row in csv.DictReader(io.StringIO(text), delimiter=';'):
            record = spanish_record(row, galicia)
            if record and record['lat'] is not None and record['lon'] is not None:
                if any(distance((record['lat'], record['lon']), center) <= 8 for center in points.values()):
                    records.append(record)
    SOURCES.mkdir(parents=True, exist_ok=True)
    (SOURCES / 'espanha-verificado.json').write_text(json.dumps(records, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def assign_city(record: dict[str, Any], cities: dict[str, dict[str, str]], points: dict[str, tuple[float, float]]) -> tuple[str, float | None] | None:
    if record.get('lat') is not None and record.get('lon') is not None:
        distances = [(cid, distance((record['lat'], record['lon']), point)) for cid, point in points.items() if cities[cid]['pais'] == 'Espanha']
        nearest = min(distances, key=lambda pair: pair[1])
        return nearest if nearest[1] <= 8 else None
    address = normalize(record['address'])
    aliases = {'CID-043': 'rates', 'CID-045': 'balugaes', 'CID-047': 'rubiaes', 'CID-048': 'valenca'}
    locality = address.split('|')[-2] if address.count('|') >= 2 else address
    for cid, city in cities.items():
        name = aliases.get(cid, normalize(city['nome']))
        if city['pais'] == 'Portugal' and re.search(r'\b' + re.escape(name) + r'\b', locality):
            return cid, None
    return None


def category(record: dict[str, Any]) -> str:
    stars = re.search(r'([1-5])\s*(?:ª\s*-\s*[1-5]\s*)?(?:estrella|estrela|\*)', normalize(record['classification']))
    if stars and int(stars[1]) >= 3:
        return 'Premium'
    return 'Conforto' if stars and int(stars[1]) == 2 else 'Economica'


if __name__ == '__main__':
    refresh_spain()
