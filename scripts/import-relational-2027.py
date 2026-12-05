"""Build the website snapshot from the supplied relational CSV export (EUR)."""
from __future__ import annotations

import csv
import json
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'public/data/base-2027'


def table(name: str) -> list[dict[str, str]]:
    with (SOURCE / f'{name}.csv').open(encoding='utf-8-sig', newline='') as stream:
        return list(csv.DictReader(stream, delimiter=';'))


def offset(value: str, days: int) -> str:
    return (date.fromisoformat(value) + timedelta(days=days)).isoformat()


def prices() -> list[dict[str, object]]:
    result: dict[tuple[str, str, str], dict[str, object]] = {}
    for row in table('preco_roteiro'):
        occupancy = 'individual' if row['tipo_quarto'] == 'single' else 'duplo'
        key = (row['codigo_roteiro'], row['codigo_categoria'], occupancy)
        cents = round(float(row['valor_por_pessoa']) * 100)
        if key in result and result[key]['unitCents'] != cents:
            raise ValueError(f'Tarifas distintas para quartos duplos: {key}')
        result[key] = {'routeId': key[0], 'category': key[1], 'occupancy': occupancy,
                       'unitCents': cents}
    return list(result.values())


def build() -> dict[str, object]:
    cities = {r['codigo_cidade']: r for r in table('cidade')}
    stages: dict[str, list[str]] = defaultdict(list)
    for row in sorted(table('roteiro_etapa'), key=lambda r: int(r['ordem'])):
        name = cities[row['codigo_cidade']]['nome']
        if name not in stages[row['codigo_roteiro']]:
            stages[row['codigo_roteiro']].append(name)
    routes = [{
        'id': r['codigo_roteiro'], 'name': r['nome_completo'], 'shortName': r['nome_curto'],
        'modality': 'A pé', 'country': ' / '.join(dict.fromkeys(
            cities[e['codigo_cidade']]['pais'] for e in table('roteiro_etapa')
            if e['codigo_roteiro'] == r['codigo_roteiro'])) or 'Não informado',
        'days': int(r['numero_dias']) if r['numero_dias'] else None,
        'distanceKm': float(r['distancia_total_km']) if r['distancia_total_km'] else None,
        'stages': stages[r['codigo_roteiro']],
    } for r in table('roteiro')]
    route_map = {r['id']: r for r in routes}
    departures = [{
        'id': r['codigo_saida'], 'routeId': r['codigo_roteiro'], 'date': r['data_inicio'],
        'endDate': offset(r['data_inicio'], int(route_map[r['codigo_roteiro']]['days']) - 1),
        'capacity': int(r['numero_vagas_grupo']),
        'transferConfirmed': r['transfer_confirmado'] == 'sim',
        'transferDue': offset(r['data_inicio'], -30),
    } for r in table('saida')]
    dep_map = {r['id']: r for r in departures}
    partners = {r['codigo_parceiro']: r for r in table('parceiro')}
    linked_partners = [{
        'id': f"{r['codigo_roteiro']}:{r['codigo_parceiro']}",
        'sourceId': r['codigo_parceiro'], 'routeId': r['codigo_roteiro'],
        'name': partners[r['codigo_parceiro']]['nome'],
        'locality': cities[partners[r['codigo_parceiro']]['codigo_cidade']]['nome'],
        'rooms': int(partners[r['codigo_parceiro']]['numero_quartos']),
        'hotelCategory': partners[r['codigo_parceiro']]['codigo_categoria'],
        'cityId': partners[r['codigo_parceiro']]['codigo_cidade'],
        'country': cities[partners[r['codigo_parceiro']]['codigo_cidade']]['pais'],
    } for r in table('roteiro_parceiro')]
    travelers: dict[str, list[str]] = defaultdict(list)
    rooms: dict[str, set[str]] = defaultdict(set)
    room_counts: dict[str, Counter[str]] = defaultdict(Counter)
    for row in table('reserva_viajante'):
        travelers[row['codigo_reserva']].append(row['codigo_cliente'])
        rooms[row['codigo_reserva']].add(row['tipo_quarto'])
        room_counts[row['codigo_reserva']][row['tipo_quarto']] += 1
    bookings = [{
        'id': r['codigo_reserva'], 'customerId': r['codigo_cliente_titular'],
        'travelerIds': travelers[r['codigo_reserva']], 'leadId': r['codigo_contato_comercial'],
        'departureId': r['codigo_saida_contratada'], 'bookedAt': r['data_contratacao'],
        'confirmedAt': r['data_confirmacao'] or None,
        'status': {'confirmada': 'confirmed', 'pendente': 'pending', 'cancelada': 'cancelled'}[r['situacao']],
        'category': r['codigo_categoria'], 'totalAmount': float(r['valor_total_reserva']),
        'formComplete': r['ficha_cadastro_completa'] == 'sim',
        'cancellationReason': r['motivo_cancelamento'] or None,
        'occupancy': 'individual' if rooms[r['codigo_reserva']] == {'single'} else 'duplo',
        'roomCount': sum(number if kind == 'single' else (number + 1) // 2
                         for kind, number in room_counts[r['codigo_reserva']].items()),
    } for r in table('reserva')]
    booking_categories: dict[str, set[str]] = defaultdict(set)
    for booking in bookings:
        booking_categories[booking['departureId']].add(booking['category'])
    if any(len(categories) != 1 for categories in booking_categories.values()):
        raise ValueError('É necessário ratear hospedagens de saídas com múltiplas categorias.')
    allocations = [{
        'id': r['codigo_hospedagem'], 'departureId': r['codigo_saida'],
        'partnerId': f"{dep_map[r['codigo_saida']]['routeId']}:{r['codigo_parceiro']}",
        'locality': cities[partners[r['codigo_parceiro']]['codigo_cidade']]['nome'],
        'date': r['data_hospedagem'],
        'category': next(iter(booking_categories[r['codigo_saida']])),
        'partnerCategory': partners[r['codigo_parceiro']]['codigo_categoria'],
        'capacity': int(r['quantidade_vagas_contratadas']),
        'confirmed': r['confirmado_pelo_hotel'] == 'sim',
    } for r in table('hospedagem_saida')]
    return {
        'metadata': {'source_type': 'relational_demo', 'version': 'relational-2027-v1', 'seed': 2027,
                     'generatedAt': '2026-12-04T00:00:00Z', 'referenceDate': '2027-10-24',
                     'historyStart': '2027-01-01', 'historyEnd': '2027-09-30', 'currency': 'EUR'},
        'routes': routes, 'departures': departures, 'partners': linked_partners,
        'routeNights': [{'id': f"{r['codigo_roteiro']}:{r['ordem']}", 'routeId': r['codigo_roteiro'],
                         'order': int(r['ordem']), 'day': int(r['dia_inicio_etapa']),
                         'nights': int(r['noites']), 'cityId': r['codigo_cidade'],
                         'city': cities[r['codigo_cidade']]['nome'],
                         'country': cities[r['codigo_cidade']]['pais'], 'kind': r['tipo_etapa']}
                        for r in table('roteiro_etapa')],
        'customers': [{'id': r['codigo_cliente'], 'label': r['nome']} for r in table('cliente')],
        'bookings': bookings, 'allocations': allocations,
        'prices': prices(),
        'leads': [{
            'id': r['codigo_contato'], 'routeId': r['codigo_roteiro_interesse'],
            'customerId': r['codigo_cliente'], 'category': r['codigo_categoria_interesse'],
            'createdAt': r['data_primeiro_contato'], 'channel': r['canal_origem'],
            'stage': {'novo': 'new', 'qualificado': 'qualified', 'proposta': 'proposal',
                      'fechou': 'won', 'perdido': 'lost'}[r['situacao']],
            'potentialValue': float(r['valor_estimado_venda']),
        } for r in table('lead')],
        'costs': [{
            'id': r['codigo_custo'], 'departureId': r['codigo_saida'], 'category': r['tipo'],
            'date': dep_map[r['codigo_saida']]['date'], 'incurredAt': r['data'],
            'budget': float(r['valor_orcado']), 'amount': float(r['valor_real_ou_estimado']),
            'status': 'realized' if dep_map[r['codigo_saida']]['date'] <= '2027-10-24' else 'estimated',
        } for r in table('custo_saida')],
        'payments': [{'id': r['codigo_pagamento'], 'bookingId': r['codigo_reserva'],
                      'date': r['data_recebimento'], 'amount': float(r['valor_recebido'])}
                     for r in table('pagamento')],
        'feedback': [{
            'id': r['codigo_resposta'], 'bookingId': r['codigo_reserva'], 'date': r['data_resposta'],
            'nps': int(r['nota_geral_0_10']), 'service': int(r['nota_atendimento_0_10']),
            'accommodation': int(r['nota_hospedagem_0_10']), 'logistics': int(r['nota_logistica_0_10']),
            'comment': r['comentario'],
        } for r in table('pesquisa')],
    }


if __name__ == '__main__':
    target = ROOT / 'public/data/relational-2027.json'
    target.write_text(json.dumps(build(), ensure_ascii=False, indent=2), encoding='utf-8')
    print(f'Snapshot relacional exportado: {target}')
