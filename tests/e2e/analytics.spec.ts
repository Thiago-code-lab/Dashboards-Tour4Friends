import { test, expect } from '@playwright/test';

test('demanda apresenta análises mantidas e previsão com limites explícitos', async ({ page }) => {
  await page.goto('#/demanda');
  await expect(
    page.getByRole('heading', { name: 'Validação temporal', exact: true }),
  ).toBeVisible();
  await expect(page.getByTestId('seasonality-analysis')).toBeVisible();
  await page.getByRole('button', { name: 'Cancelamentos', exact: true }).click();
  await expect(page.getByTestId('cancellation-analysis')).toContainText('Wilson');
  await page.getByLabel('Agrupar análise por', { exact: true }).selectOption('Canal');
  await expect(
    page.getByRole('table', { name: 'Taxas e intervalos de cancelamento', exact: true }),
  ).toBeVisible();
  await expect(page.getByRole('button', { name: 'Satisfação', exact: true })).toHaveCount(0);
  await expect(
    page.getByRole('heading', { name: 'Anomalias estatísticas', exact: true }),
  ).toHaveCount(0);
  const fingerprint = await page.getByTestId('analytics-fingerprint').innerText();
  await page.getByLabel('Filtrar roteiro', { exact: true }).selectOption('ROT-005');
  await page.getByRole('button', { name: 'Aplicar', exact: true }).click();
  await expect(page.getByTestId('analytics-fingerprint')).not.toHaveText(fingerprint);
  await expect(page.getByTestId('final-evaluation')).toBeVisible();
});

test('simulação preserva a base e permite consultar capacidade por data e etapa', async ({
  page,
}) => {
  await page.goto('#/demanda');
  await page.getByLabel('Selecionar base de dados').selectOption('historica-2026');
  const fingerprint = await page.getByTestId('analytics-fingerprint').innerText();
  await page.getByRole('button', { name: 'Simular +10%', exact: true }).click();
  await expect(page.getByLabel('Variação do cenário')).toHaveValue('10');
  await page.getByLabel('Vagas extras por saída', { exact: true }).selectOption('5');
  await page.getByLabel('Alteração de capacidade contratada', { exact: true }).selectOption('-30');
  await page.getByText('Consultar hospedagens por etapa e exportar dados', { exact: true }).click();
  await page
    .getByRole('checkbox', { name: 'Mostrar somente insuficiências', exact: true })
    .uncheck();
  await expect(
    page.getByRole('heading', { name: 'Planejamento de capacidade', exact: true }),
  ).toBeVisible();
  await expect(page.locator('main')).not.toContainText(/NaN|Infinity/);
  await expect(page.getByTestId('analytics-fingerprint')).toHaveText(fingerprint);
});
