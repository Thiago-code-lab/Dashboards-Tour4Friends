import { expect, test } from '@playwright/test';
import { readFileSync } from 'node:fs';

test('base operacional curta renderiza sete gráficos e mantém os compromissos sem previsão', async ({ page }) => {
  await page.goto('#/demanda');
  await expect(page.getByTestId('analytics-fingerprint')).toBeVisible();
  for (const label of ['Gráfico de demanda mensal observada',
    'Gráfico de Viajantes confirmados por roteiro', 'Gráfico de Reservas por situação',
    'Gráfico de Viajantes confirmados nas saídas futuras', 'Gráfico de Vagas nas saídas futuras',
    'Gráfico de Média de viajantes', 'Gráfico de Meses em cada faixa de viajantes']) {
    const chart = page.getByRole('img', { name: label, exact: true });
    await expect(chart.locator('svg')).toBeVisible();
    expect(await chart.locator('.recharts-line-curve,.recharts-bar-rectangle').count(), label).toBeGreaterThan(0);
    expect(await chart.evaluate((node) => node.clientHeight)).toBeGreaterThan(100);
  }
  await expect(page.getByRole('button', { name: 'Simular +10%' })).toBeDisabled();
  await expect(page.getByRole('table', { name: 'Saídas futuras cadastradas', exact: true })).toContainText('10');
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
