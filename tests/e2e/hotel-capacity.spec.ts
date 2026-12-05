import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

test('consulta capacidade, projeta superlotação e prepara contactos', async ({ page }, info) => {
  const errors: string[] = [];
  page.on('pageerror', (error) => errors.push(error.message));
  await page.goto('#/hospedagens');
  await expect(
    page.getByRole('heading', { name: 'Hospedagens e capacidade', exact: true }),
  ).toBeVisible();
  await expect(
    page.getByRole('table', { name: 'Plano de reserva por pernoite', exact: true }),
  ).toBeVisible();
  await expect(page.getByText('39 noites calculadas', { exact: false })).toBeVisible();
  await expect(page.locator('.metric-value').first()).not.toHaveText('—');
  await expect(page.locator('.metric-value').nth(1)).not.toHaveText('—');
  await page.getByLabel('Categoria pretendida', { exact: true }).selectOption('Premium');
  await expect(
    page.getByText('Fallback Conforto (cidade sem hotel Premium)').first(),
  ).toBeVisible();
  await page
    .getByRole('button', { name: 'Gerar Lista de Hotéis para Cotação/Reserva', exact: true })
    .click();
  const dialog = page.getByRole('dialog');
  await expect(dialog).toContainText('39 noites');
  await expect(dialog.getByLabel('Texto da solicitação de bloqueio')).toHaveValue(/PAR-/);
  await page
    .getByRole('button', { name: 'Copiar Roteiro de Solicitação de Bloqueio', exact: true })
    .click();
  await expect(dialog.getByRole('status')).toBeVisible();
  await page.getByRole('button', { name: 'Fechar painel' }).click();
  await page.getByLabel('Viajantes da consulta', { exact: true }).fill('100');
  await page.getByLabel('Quartos solicitados', { exact: true }).fill('100');
  await expect(
    page
      .locator('.hotel-status-summary > span')
      .filter({ hasText: 'Superlotação projetada' })
      .first(),
  ).toBeVisible();
  await page
    .getByLabel('Filtrar situação hoteleira', { exact: true })
    .selectOption('Superlotação projetada');
  const table = page.getByRole('table', { name: 'Plano de reserva por pernoite', exact: true });
  await expect(table.locator('tbody tr').first()).toContainText('Faltam');
  const download = page.waitForEvent('download');
  await table
    .locator('..')
    .locator('..')
    .getByRole('button', { name: 'Exportar CSV', exact: true })
    .click();
  expect((await download).suggestedFilename()).toBe('t4f-plano-hospedagens-2027.csv');
  await page.getByLabel('Caminho de referência', { exact: true }).selectOption('Caminho Primitivo');
  await expect(
    page.getByRole('table', { name: 'Capacidade estrutural das cidades', exact: true }),
  ).toContainText('Berducedo');
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(
    true,
  );
  await page.screenshot({
    path: `artifacts/hotel-capacity-${info.project.name}.png`,
    fullPage: true,
  });
  expect(errors).toEqual([]);
});

test('trata calendário ausente, entradas inválidas e acessibilidade', async ({ page }) => {
  await page.goto('#/hospedagens');
  await page.getByLabel('Roteiro da consulta', { exact: true }).selectOption('ROT-004');
  await expect(
    page.getByText('Este roteiro não possui pernoites operacionais cadastrados.', { exact: false }),
  ).toBeVisible();
  await expect(
    page.getByRole('button', { name: 'Gerar Lista de Hotéis para Cotação/Reserva', exact: true }),
  ).toBeDisabled();
  await page.getByLabel('Roteiro da consulta', { exact: true }).selectOption('ROT-003');
  await page.getByLabel('Viajantes da consulta', { exact: true }).fill('10');
  await expect(page.getByRole('alert')).toBeVisible();
  await page.getByLabel('Viajantes da consulta', { exact: true }).fill('2');
  await page.locator('.hotel-contract-details summary').click();
  await expect(page.getByRole('checkbox', { name: /Somente utilizações/ })).not.toBeChecked();
  const audit = await new AxeBuilder({ page })
    .withTags(['wcag2a', 'wcag2aa', 'wcag21aa'])
    .analyze();
  expect(audit.violations).toEqual([]);
});
