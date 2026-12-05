import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';
import { resolve } from 'node:path';

test('troca fontes, isola preferências e importa a planilha histórica corrigida', async ({ page }) => {
  test.setTimeout(90000);
  await page.goto('#/reservas');
  const picker = page.getByLabel('Selecionar base de dados', { exact: true });
  await expect(picker).toHaveValue('operacional-2027');
  await expect(page.locator('.source-picker')).toContainText('20 clientes · 168 hotéis · 62 cidades');
  await page.getByLabel('Filtrar roteiro', { exact: true }).selectOption('ROT-002');
  await picker.selectOption('historica-2026');
  await expect(page.locator('.source-picker')).toContainText('40 clientes · 160 hotéis · 62 cidades');
  await expect(page.getByLabel('Data inicial', { exact: true })).toHaveValue('2026-01-01');
  await expect(page.getByLabel('Filtrar roteiro', { exact: true })).toHaveValue('all');
  await page.getByRole('tab', { name: /Clientes & Perfil/ }).click();
  await expect(page.getByRole('heading', { name: 'Base de clientes importada' })).toBeVisible();
  const audit = await new AxeBuilder({ page }).withTags(['wcag2a', 'wcag2aa', 'wcag21aa']).analyze();
  expect(audit.violations.map((row) => ({ id: row.id, targets: row.nodes.map((node) => node.target) }))).toEqual([]);
  await picker.selectOption('operacional-2027');
  await expect(page.getByLabel('Filtrar roteiro', { exact: true })).toHaveValue('ROT-002');
  await page.getByLabel('Arquivo XLSX da base relacional').setInputFiles(resolve('data/banco_dados_3fn_v5_tour4friends_corrigido.xlsx'));
  await expect(picker).toHaveValue('importada');
  await expect(page.locator('.source-picker')).toContainText('40 clientes');
  await expect(page.getByLabel('Data inicial', { exact: true })).toHaveValue('2026-05-01');
  await expect(page.getByRole('status').filter({ hasText: 'Dados validados em memória' })).toBeVisible();
  await page.reload();
  await expect(picker).toHaveValue('operacional-2027');
});

test('importação inválida conserva fonte, filtros e dados', async ({ page }) => {
  await page.goto('#/');
  await expect(page.locator('.source-picker')).toContainText('20 clientes');
  await page.getByLabel('Arquivo XLSX da base relacional').setInputFiles({
    name: 'invalida.xlsx', mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    buffer: Buffer.from('Isto não é uma planilha'),
  });
  await expect(page.locator('.source-picker [role=alert]')).toBeVisible();
  await expect(page.getByLabel('Selecionar base de dados', { exact: true })).toHaveValue('operacional-2027');
  await expect(page.locator('.source-picker')).toContainText('20 clientes');
});
