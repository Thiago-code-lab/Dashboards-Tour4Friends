import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

test('consulta referências por etapa e categoria sem alterar o orçamento', async ({
  page,
}, testInfo) => {
  await page.goto('#/catalogo');
  await page.getByLabel('Data de início', { exact: true }).fill('2027-05-10');
  await expect(page.getByTestId('accommodation-count')).toContainText('3 sugestões');
  await page.getByRole('button', { name: 'Adicionar hospedagem', exact: true }).click();
  await page.getByLabel('Cidade 1', { exact: true }).fill('Sarria');
  await page.getByLabel('Etapa 1', { exact: true }).fill('Pernoite informado pelo usuário');
  await page.getByLabel('Custo EUR 1', { exact: true }).fill('200,00');
  await page.getByRole('checkbox').check();
  await expect(page.getByTestId('commercial-result')).toContainText('1.330,00');
  await page.getByLabel('Categoria das sugestões', { exact: true }).selectOption('Econômico');
  await expect(page.getByTestId('accommodation-count')).toContainText('1 sugestão');
  await expect(page.getByTestId('commercial-result')).toContainText('1.330,00');
  await expect(page.getByLabel('Categoria comercial', { exact: true })).toHaveValue('Standard');

  await page.getByLabel('Ponto de partida', { exact: true }).selectOption('sjpp');
  await expect(page.getByTestId('reference-totals')).toHaveText(
    '34 etapas de referência · 777,7 km de referência.',
  );
  await expect(page.getByTestId('reference-comparison')).toContainText(
    'planilha com 34 etapas; tabela comercial com 32',
  );
  await expect(page.getByTestId('accommodation-count')).toContainText('102 sugestões');
  await expect(page.getByTestId('operational-totals')).toHaveCount(0);
  await page.getByLabel('Categoria das sugestões', { exact: true }).selectOption('Standard');
  await expect(page.getByTestId('accommodation-count')).toContainText('34 sugestões');
  await page.getByLabel('Etapa das sugestões', { exact: true }).selectOption('1');
  const hotels = page.getByRole('table', {
    name: 'Sugestões documentais de hospedagem',
    exact: true,
  });
  await expect(hotels.locator('tbody tr')).toHaveCount(1);
  await expect(hotels).toContainText('La Posada de Roncesvalles');
  await expect(hotels).toContainText('2. Standard (Boa/Conforto)');
  await expect(hotels).toContainText('Sugestão não verificada');
  await expect(
    hotels.getByRole('columnheader', { name: /Preço|Vagas|Disponibilidade/ }),
  ).toHaveCount(0);
  await page.getByLabel('Categoria das sugestões', { exact: true }).selectOption('Todas');
  await expect(hotels.locator('tbody tr')).toHaveCount(3);
  const panel = page
    .getByRole('heading', { name: 'Hospedagens de referência', exact: true })
    .locator('..')
    .locator('..')
    .locator('..');
  await panel.screenshot({
    path: `artifacts/hospitality03/${testInfo.project.name}-suggestions.png`,
  });
  const reference = page
    .getByRole('heading', { name: 'Percurso documental de referência', exact: true })
    .locator('..')
    .locator('..')
    .locator('..');
  await reference.screenshot({
    path: `artifacts/hospitality03/${testInfo.project.name}-reference.png`,
  });
  const accessibility = await new AxeBuilder({ page })
    .withTags(['wcag2a', 'wcag2aa', 'wcag21aa'])
    .analyze();
  expect(accessibility.violations).toEqual([]);
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(
    true,
  );

  await page.getByLabel('Caminho', { exact: true }).selectOption('Português');
  await expect(page.getByTestId('reference-totals')).toHaveText(
    '26 etapas de referência · 611,4 km de referência.',
  );
  await expect(page.getByTestId('accommodation-count')).toContainText('78 sugestões');
  await expect(page.getByTestId('commercial-sale')).toHaveText('Preço não informado');
  await page.getByLabel('Categoria das sugestões', { exact: true }).selectOption('Econômico');
  await expect(page.getByTestId('accommodation-count')).toContainText('26 sugestões');
  await page.getByLabel('Etapa das sugestões', { exact: true }).selectOption('1');
  await expect(hotels).toContainText('VFX Guest House');
  await expect(hotels).toContainText('3. Sugestão Boa/Alternativa (Suíte)');
  await expect(page.getByTestId('commercial-sale')).toHaveText('Preço não informado');

  for (const route of ['porto-central', 'porto-costa', 'tui-valenca']) {
    await page.getByLabel('Ponto de partida', { exact: true }).selectOption(route);
    await expect(hotels).toHaveCount(0);
    await expect(page.getByTestId('reference-totals')).toHaveCount(0);
    await expect(page.getByText(/Sem sugestões vinculadas a este roteiro/)).toBeVisible();
  }
});
