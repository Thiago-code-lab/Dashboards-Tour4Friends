import { expect, test } from '@playwright/test';
import { readFileSync } from 'node:fs';

test('demanda apresenta formatos distintos e preserva os valores e dados consultáveis', async ({ page }) => {
  await page.goto('#/demanda');
  await expect(page.getByTestId('analytics-fingerprint')).toBeVisible();
  const estimate = page.locator('.kpi').filter({ hasText: 'Estimativa de demanda' });
  await expect(estimate.locator('.metric-value')).toHaveText('30');
  await expect(estimate).toContainText('Indicativa · próximos 6 meses');
  await page.getByLabel('Horizonte da previsão').selectOption('12');
  await expect(estimate.locator('.metric-value')).toHaveText('60');
  await page.getByLabel('Horizonte da previsão').selectOption('6');
  for (const label of ['Gráfico de demanda mensal observada',
    'Gráfico de Viajantes confirmados por roteiro', 'Distribuição dos meses por volume de viajantes']) {
    const chart = page.getByRole('img', { name: label, exact: true });
    await expect(chart.locator('svg')).toBeVisible();
    expect(await chart.locator('.recharts-line-curve,.recharts-bar-rectangle').count(), label).toBeGreaterThan(0);
    expect(await chart.evaluate((node) => node.clientHeight)).toBeGreaterThan(100);
  }
  await expect(page.locator('.reservation-ring .recharts-pie-sector')).toHaveCount(3);
  await expect(page.locator('.reservation-ring-center')).toContainText('90%');
  await expect(page.locator('.reservation-key')).toContainText('20 reservas');
  await expect(page.locator('.season-tile')).toHaveCount(12);
  await expect(page.locator('.season-level-unknown.season-tile')).toHaveCount(7);
  await expect(page.getByRole('meter', { name: /Viajantes confirmados em/ }).first()).toHaveAttribute('aria-valuenow', '10');
  await expect(page.getByRole('button', { name: 'Simular +10%' })).toBeDisabled();
  await page.getByText('Consultar planejamento mensal e exportar dados', { exact: true }).click();
  await expect(page.getByRole('table', { name: 'Saídas futuras cadastradas', exact: true })).toContainText('10');
  await page.getByText('Consultar hospedagens por etapa e exportar dados', { exact: true }).click();
  await expect(page.getByRole('table', { name: 'Capacidade por data e etapa', exact: true })).toBeVisible();
  await expect(page.getByRole('table', { name: 'Comparação de modelos na validação', exact: true })).toHaveCount(0);
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
});

test('base histórica exibe a previsão exploratória sem fingir validação independente', async ({ page }) => {
  await page.goto('#/demanda');
  await page.getByLabel('Selecionar base de dados').selectOption('historica-2026');
  await expect(page.getByRole('img', { name: 'Gráfico de demanda mensal observada em azul e prevista em cinza tracejado' }).locator('.recharts-line-curve')).toHaveCount(2);
  await expect(page.getByTestId('final-evaluation')).toContainText('Histórico insuficiente');
  await expect(page.getByRole('button', { name: 'Simular +10%' })).toBeEnabled();
  await page.getByRole('button', { name: 'Simular +10%' }).click();
  await expect(page.getByLabel('Variação do cenário')).toHaveValue('10');
});

test('com treze meses mostra o gráfico da validação disponível em vez de um horizonte vazio', async ({ page }) => {
  await page.route('**/data/operacional-2027.json', (route) =>
    route.fulfill({ contentType: 'application/json', body: readFileSync('public/data/demo.json', 'utf8') }));
  await page.goto('#/demanda');
  await expect(page.getByTestId('analytics-fingerprint')).toBeVisible();
  await page.getByLabel('Data inicial', { exact: true }).fill('2025-10-01');
  await page.getByLabel('Data final', { exact: true }).fill('2026-10-31');
  await expect(page.getByLabel('Horizonte da validação')).toHaveValue('1');
  await expect(page.getByRole('img', { name: 'Observado e previsto em uma única origem de validação' }).locator('svg')).toBeVisible();
});
