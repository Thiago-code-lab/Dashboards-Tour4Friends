import { expect, test } from '@playwright/test';

test.use({ storageState: { cookies: [], origins: [] } });

test('recarregar o laboratório preserva os filtros históricos sem aplicar o período de 2027', async ({
  page,
}) => {
  await page.addInitScript(() => {
    localStorage.setItem('t4f-demo-source', 'relational-2027');
    sessionStorage.setItem('t4f-data-mode', 'api');
    localStorage.setItem(
      't4f-preferences-v1',
      JSON.stringify({
        filters: {
          start: '2024-01-01',
          end: '2026-12-31',
          route: 'all',
          modality: 'all',
          category: 'all',
        },
        thresholds: { attention: 75, critical: 85, costOverrun: 20 },
        statuses: {},
      }),
    );
  });
  await page.goto('#/operacoes');
  await expect(
    page.getByRole('heading', { name: 'Entre no ambiente conectado', exact: true }),
  ).toBeVisible();
  const filters = await page.evaluate(
    () => JSON.parse(localStorage.getItem('t4f-preferences-v1')!).filters,
  );
  expect(filters.start).toBe('2024-01-01');
  expect(filters.end).toBe('2026-12-31');
});

test('base 2027 alimenta os módulos, preserva moeda e permite voltar ao histórico', async ({
  page,
}) => {
  const errors: string[] = [];
  page.on('pageerror', (error) => errors.push(error.message));
  await page.goto('#/');
  await expect(page.getByLabel('Base dos painéis')).toHaveValue('relational-2027');
  await expect(page.getByText('Visão consolidada · EUR')).toBeVisible();
  await expect(
    page.getByText('Sem projeção disponível para calcular tendência.', { exact: true }),
  ).toBeVisible();
  await expect(page.getByText('20 reservas · valores em euros', { exact: false })).toBeVisible();
  await page.goto('#/reservas');
  await expect(
    page.getByRole('heading', { name: 'Reservas e comercial', exact: true }),
  ).toBeVisible();
  await expect(page.getByText('20 reservas', { exact: true })).toBeVisible();
  await expect(page.getByText('Mariana Almeida', { exact: true }).first()).toBeVisible();
  await page.goto('#/financeiro');
  await expect(page.getByText('80.530,00', { exact: false }).first()).toBeVisible();
  await expect(page.getByText('R$', { exact: false })).toHaveCount(0);
  await page.goto('#/demanda');
  await expect(page.getByText('5 meses completos', { exact: true })).toBeVisible();
  await page.goto('#/roteiros');
  await page.getByLabel('Filtrar caminho', { exact: true }).selectOption('Francês');
  await expect(page.getByLabel('Filtrar roteiro').locator('option')).toHaveCount(4);
  await page.getByLabel('Filtrar caminho', { exact: true }).selectOption('Português');
  await expect(page.getByLabel('Filtrar roteiro').locator('option')).toHaveCount(5);
  await page.getByRole('button', { name: 'Aplicar', exact: true }).click();
  await page
    .getByRole('button', {
      name: 'Caminho Português desde Lisboa a Santiago de Compostela',
      exact: true,
    })
    .click();
  await expect(page.getByText('Duração não informada', { exact: false })).toBeVisible();
  await page.getByLabel('Base dos painéis').selectOption('historical');
  await page.goto('#/');
  await expect(page.getByText('Visão consolidada · BRL')).toBeVisible();
  await page.getByLabel('Base dos painéis').selectOption('relational-2027');
  await expect(page.getByText('Visão consolidada · EUR')).toBeVisible();
  await page.reload();
  await expect(page.getByText('Visão consolidada · EUR')).toBeVisible();
  const zip = await page.request.get('downloads/tour4friends_csv_sql_2027.zip');
  expect(zip.ok()).toBe(true);
  expect((await zip.body()).subarray(0, 2).toString()).toBe('PK');
  expect(errors).toEqual([]);
});

test('todos os módulos usam a base 2027 sem erros ou overflow', async ({ page }, testInfo) => {
  const failures: string[] = [];
  page.on('pageerror', (error) => failures.push(error.message));
  for (const path of [
    '',
    'reservas',
    'roteiros',
    'hospedagens',
    'operacoes',
    'experiencia',
    'financeiro',
    'demanda',
    'relatorios',
    'metodologia',
    'catalogo',
  ]) {
    await page.goto(`#/${path}`);
    await expect(page.getByLabel('Carregando dashboard', { exact: true })).toHaveCount(0);
    await expect(page.locator('h1').first()).toBeVisible();
    await expect(page.getByLabel('Base dos painéis')).toHaveValue('relational-2027');
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(
      true,
    );
  }
  await page.goto('#/');
  await expect(page.getByText('Visão consolidada · EUR')).toBeVisible();
  await page.screenshot({
    path: `artifacts/relational-2027-${testInfo.project.name}.png`,
    fullPage: true,
  });
  expect(failures).toEqual([]);
});
