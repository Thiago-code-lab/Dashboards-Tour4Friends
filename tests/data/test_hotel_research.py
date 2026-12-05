"""Prevent fabricated coverage and destructive research seed regressions."""
from __future__ import annotations

import csv
import json
import sqlite3
import unittest
from collections import Counter
from pathlib import Path

import openpyxl

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / 'data'


class HotelResearchTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        with (DATA / 'alojamentos_reais_tour4friends.csv').open(encoding='utf-8-sig', newline='') as handle:
            cls.rows = list(csv.DictReader(handle, delimiter=';'))
        cls.bundle = json.loads((ROOT / 'public/data/operacional-2027.tables.json').read_text(encoding='utf-8'))['tables']

    def test_records_have_official_evidence_and_coverage_is_honest(self) -> None:
        source_ids = {row['registry'] for name in ['espanha-verificado.json', 'rnet-verificado.json']
                      for row in json.loads((DATA / 'sources' / name).read_text(encoding='utf-8'))}
        report = json.loads((DATA / 'alojamentos_reais_cobertura.json').read_text(encoding='utf-8'))
        counts = Counter(row['codigo_cidade'] for row in self.rows)
        self.assertEqual(report['hoteis'], len(self.rows))
        self.assertEqual(len({row['codigo_parceiro'] for row in self.rows}), len(self.rows))
        self.assertTrue(report['pendencias'])
        for city in report['cobertura']:
            self.assertEqual(city['verificados'], counts[city['codigo_cidade']])
        for row in self.rows:
            self.assertIn(row['registro_oficial'], source_ids)
            self.assertTrue(row['fonte_url'].startswith('https://'))
            self.assertGreater(int(row['numero_quartos']), 0)
            self.assertNotIn('Traçado', row['nome_hotel'])
            self.assertNotIn('SIM - ', row['nome_hotel'])
            if row['registro_oficial'].startswith('REAT-'):
                self.assertEqual(row['email'], 'não divulgado')

    def test_seed_is_idempotent_and_preserves_all_historical_foreign_keys(self) -> None:
        connection = sqlite3.connect(':memory:')
        connection.executescript('''
            PRAGMA foreign_keys=ON;
            CREATE TABLE cidade(codigo_cidade TEXT PRIMARY KEY);
            CREATE TABLE categoria(codigo_categoria TEXT PRIMARY KEY);
            CREATE TABLE roteiro(codigo_roteiro TEXT PRIMARY KEY);
            CREATE TABLE parceiro(codigo_parceiro TEXT PRIMARY KEY,nome TEXT,codigo_cidade TEXT REFERENCES cidade,
                numero_quartos INTEGER CHECK(numero_quartos>0),codigo_categoria TEXT REFERENCES categoria);
            CREATE TABLE roteiro_parceiro(codigo_roteiro TEXT REFERENCES roteiro,codigo_parceiro TEXT REFERENCES parceiro,
                PRIMARY KEY(codigo_roteiro,codigo_parceiro));
            CREATE TABLE hospedagem(codigo_hospedagem TEXT PRIMARY KEY,codigo_parceiro TEXT REFERENCES parceiro);
        ''')
        try:
            for name, key in [('cidade', 'codigo_cidade'), ('categoria', 'codigo_categoria'), ('roteiro', 'codigo_roteiro')]:
                connection.executemany(f'INSERT INTO {name} VALUES (?)', [(row[key],) for row in self.bundle[name]])
            original = [tuple(row[key] for key in ['codigo_parceiro', 'nome', 'codigo_cidade', 'numero_quartos', 'codigo_categoria']) for row in self.bundle['parceiro']]
            connection.executemany('INSERT INTO parceiro VALUES (?,?,?,?,?)', original)
            connection.executemany('INSERT INTO hospedagem VALUES (?,?)', [(row['codigo_hospedagem'], row['codigo_parceiro']) for row in self.bundle['hospedagem_saida']])
            connection.commit()
            seed = (DATA / 'alojamentos_reais_seed_mysql.sql').read_text(encoding='utf-8')
            self.assertNotIn('FOREIGN_KEY_CHECKS', seed)
            self.assertNotIn('DELETE FROM', seed)
            seed = seed.replace('START TRANSACTION;', 'BEGIN TRANSACTION;')
            connection.executescript(seed)
            first = connection.execute('SELECT COUNT(*) FROM parceiro').fetchone()[0]
            connection.executescript(seed)
            self.assertEqual(connection.execute('SELECT COUNT(*) FROM parceiro').fetchone()[0], first)
            self.assertEqual(first, len(original) + len(self.rows))
            self.assertEqual(connection.execute('PRAGMA foreign_key_check').fetchall(), [])
            original_ids = {row[0] for row in original}
            retained = [row for row in connection.execute('SELECT * FROM parceiro ORDER BY codigo_parceiro') if row[0] in original_ids]
            self.assertEqual(retained, sorted([(a,b,c,int(d),e) for a,b,c,d,e in original]))
        finally:
            connection.close()

    def test_workbook_keeps_sources_estimates_and_dynamic_summary(self) -> None:
        workbook = openpyxl.load_workbook(DATA / 'alojamentos_reais_caminhos_santiago.xlsx', read_only=True)
        try:
            self.assertEqual(set(workbook.sheetnames), {'Caminho_Frances', 'Caminho_Portugues', 'Resumo_Capacidade'})
            for name in ['Caminho_Frances', 'Caminho_Portugues']:
                self.assertIn('fonte_url', next(workbook[name].values))
                self.assertIn('base_quartos', next(workbook[name].values))
            summary = workbook['Resumo_Capacidade']
            self.assertIn('COUNTIFS', summary['E3'].value)
            self.assertIn('SUMIFS', summary['F3'].value)
            self.assertIn('Pesquisa pendente', summary['K3'].value)
        finally:
            workbook.close()


if __name__ == '__main__':
    unittest.main()
