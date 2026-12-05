import { test, expect } from '@playwright/test';
import { mkdirSync, writeFileSync } from 'node:fs';

test('candidata estática navega cinco painéis e orçamento com API e origens externas bloqueadas', async ({
  page,
  context,
  baseURL,
}, testInfo) => {
  test.setTimeout(90000);
  if (!baseURL) throw new Error('Preview de produção não configurado.');
  const origin = new URL(baseURL).origin;
  const forbiddenRequests: string[] = [];
  const errors: string[] = [];
  const failures: string[] = [];
  let staticRequests = 0;
  page.on('pageerror', (error) => errors.push(error.message));
  page.on('requestfailed', (request) => failures.push(new URL(request.url()).pathname));
  await context.route('**/*', (route) => {
    const url = new URL(route.request().url());
    if (url.hostname === 'tile.openstreetmap.org')
      return route.fulfill({
        status: 200,
        contentType: 'image/png',
        body: Buffer.from(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Wl2J8sAAAAASUVORK5CYII=',
          'base64',
        ),
      });
    if (url.origin !== origin || url.pathname.startsWith('/api/')) {
      forbiddenRequests.push(`${url.origin}${url.pathname}`);
      return route.abort('blockedbyclient');
    }
    staticRequests++;
    return route.continue();
  });
  const directory = 'artifacts/release-05';
  mkdirSync(directory, { recursive: true });
  const captured = new Set(['', 'demanda', 'reservas', 'hospedagens', 'roteiros', 'catalogo']);
  for (const route of ['', 'demanda', 'reservas', 'roteiros', 'hospedagens', 'catalogo']) {
    await page.goto(`#/${route}`);
    await expect(page.locator('h1').first()).toBeVisible();
    await expect(page.getByLabel('Carregando dashboard', { exact: true })).toHaveCount(0);
    await expect(
      page.locator('main').getByText('Base relacional 2027 · EUR', { exact: true }),
    ).toBeVisible();
    if (captured.has(route))
      await page.screenshot({
        path: `${directory}/${testInfo.project.name}-${route || 'overview'}.png`,
        fullPage: true,
      });
    if (route === 'demanda') {
      const laboratory = page.getByTestId('seasonality-analysis');
      await expect(laboratory).toContainText('meses completos');
      await laboratory.screenshot({
        path: `${directory}/${testInfo.project.name}-laboratorio.png`,
      });
    }
    await page.reload();
    await expect(page.locator('h1').first()).toBeVisible();
    await expect(page.getByLabel('Carregando dashboard', { exact: true })).toHaveCount(0);
  }
  const evidence = {
    project: testInfo.project.name,
    modules: 6,
    reloads: 6,
    staticRequests,
    forbiddenRequests,
    failures,
    errors,
  };
  writeFileSync(
    `${directory}/network-${testInfo.project.name}.json`,
    JSON.stringify(evidence, null, 2),
  );
  expect(staticRequests).toBeGreaterThan(10);
  expect(forbiddenRequests).toEqual([]);
  expect(failures).toEqual([]);
  expect(errors).toEqual([]);
});
