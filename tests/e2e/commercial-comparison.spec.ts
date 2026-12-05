import { test, expect } from '@playwright/test';

test('comparação comercial mantém os valores operacionais e o orçamento separados', async ({
  page,
}) => {
  await page.goto('#/catalogo');
  await page.getByLabel('Data de início', { exact: true }).fill('2027-05-10');
  await expect(page.getByTestId('commercial-sale')).toContainText('1.530,00');
  await expect(page.getByTestId('operational-totals')).toContainText('11 dias de pacote');
  await expect(page.getByTestId('commercial-itinerary-totals')).toContainText(
    '10 dias de pacote · 5 etapas de caminhada · 118 km',
  );
  await expect(
    page.getByText(/Divergência: Duração \(dias\): sequência operacional 11/),
  ).toBeVisible();
  await expect(
    page.getByText(/Divergência: Distância de caminhada \(km\): sequência operacional 114.4/),
  ).toBeVisible();
  await page.getByLabel('Ponto de partida', { exact: true }).selectOption('astorga');
  await expect(page.getByTestId('operational-totals')).toContainText('18 dias de pacote');
  await expect(page.getByTestId('commercial-itinerary-totals')).toContainText(
    '17 dias de pacote · 12 etapas de caminhada · 263 km',
  );
  await expect(page.getByTestId('commercial-sale')).toContainText('2.440,00');
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(
    true,
  );
  await page.getByLabel('Caminho', { exact: true }).selectOption('Português');
  await expect(page.getByTestId('commercial-sale')).toHaveText('Preço não informado');
  await expect(page.getByTestId('commercial-itinerary-totals')).toHaveCount(0);
});
