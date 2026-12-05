import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

test('base única, navegação e mapa de capacidade funcionam em todas as telas', async ({
  page,
}, info) => {
  const errors: string[] = [];
  page.on('pageerror', (error) => errors.push(error.message));
  await page.goto('#/');
  await expect(page.getByRole('heading', { name: 'Visão geral', exact: true })).toBeVisible();
  await expect(page.getByLabel('Data inicial')).toHaveValue('2027-01-01');
  await expect(page.getByRole('button', { name: 'Gerar relatório' })).toHaveCount(0);
  await expect(page.locator('.scenario-date,.notification')).toHaveCount(0);
  await expect(page.locator('.leaflet-container')).toBeVisible();
  await page.screenshot({ path: `artifacts/2027-${info.project.name}-overview.png` });
  await page.getByLabel('Roteiro no mapa', { exact: true }).selectOption('ROT-003');
  await page.locator('.map-city-list summary').click();
  await page.getByRole('button', { name: 'Sarria', exact: true }).click();
  await expect(page.getByRole('dialog')).toContainText('Hospedagens cadastradas');
  await expect(page.getByRole('dialog')).toContainText('vagas contratadas');
  await page.getByRole('button', { name: 'Fechar painel' }).click();
  for (const [path, heading] of [
    ['demanda', 'Demanda e previsões'],
    ['reservas', 'Reservas e comercial'],
    ['roteiros', 'Roteiros'],
    ['hospedagens', 'Hospedagens e capacidade'],
    ['catalogo', 'Gerador de orçamento'],
  ]) {
    await page.goto(`#/${path}`);
    await expect(page.getByRole('heading', { name: heading, exact: true })).toBeVisible();
    await expect(page.locator('.connection-bar')).toContainText('Base relacional 2027 · EUR');
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(
      true,
    );
  }
  await page.screenshot({ path: `artifacts/2027-${info.project.name}-quote.png`, fullPage: true });
  expect(errors).toEqual([]);
});

test('acessibilidade preserva escolha e mantém menu fora do filtro', async ({ page }) => {
  await page.goto('#/');
  await page.getByRole('button', { name: 'Acessibilidade', exact: true }).click();
  for (const [label, mode] of [
    ['Protanopia', 'protanopia'],
    ['Deuteranopia', 'deuteranopia'],
    ['Tritanopia', 'tritanopia'],
  ]) {
    await page.getByLabel(label, { exact: true }).focus();
    await page.keyboard.press('Enter');
    await expect(page.locator('html')).toHaveAttribute('data-vision', mode);
  }
  await page.getByLabel('Acromatopsia', { exact: true }).check();
  await expect(page.locator('html')).toHaveAttribute('data-vision', 'achromatopsia');
  expect(
    await page
      .locator('.accessibility-panel')
      .evaluate((element) => getComputedStyle(element).filter),
  ).toBe('none');
  await page.keyboard.press('Escape');
  await expect(page.getByRole('button', { name: 'Acessibilidade', exact: true })).toBeFocused();
  await page.reload();
  await expect(page.locator('html')).toHaveAttribute('data-vision', 'achromatopsia');
  await page.getByRole('button', { name: 'Acessibilidade', exact: true }).click();
  await page.getByLabel('Alto contraste', { exact: true }).check();
  expect(
    await page
      .locator('.kpi')
      .first()
      .evaluate((element) => getComputedStyle(element).backgroundColor),
  ).toBe('rgb(0, 0, 0)');
  await page.getByLabel('Normal', { exact: true }).check();
  await page.keyboard.press('Escape');
  const audit = await new AxeBuilder({ page })
    .withTags(['wcag2a', 'wcag2aa', 'wcag21aa'])
    .analyze();
  expect(audit.violations).toEqual([]);
});

test('seleção do cliente preenche orçamento e exporta PDF', async ({ page }) => {
  await page.goto('#/catalogo');
  await page.getByLabel('Nome do Cliente', { exact: true }).fill('Mariana Almeida · CLI-001');
  await expect(page.getByLabel('Data de início', { exact: true })).not.toHaveValue('');
  await expect(
    page.getByText('Dados preenchidos pela reserva mais recente', { exact: false }),
  ).toBeVisible();
  const download = page.waitForEvent('download');
  await page.getByRole('button', { name: 'Exportar Orçamento em PDF', exact: true }).click();
  expect((await download).suggestedFilename()).toBe('tour4friends-orcamento-2027.pdf');
});
