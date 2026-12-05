import { test, expect, type APIRequestContext } from '@playwright/test';
import { z } from 'zod';
import { loginSchema } from '../../src/types/api';

const base = 'http://127.0.0.1:8001/api/v1';
const bookingSchema = z.object({ version: z.number().int(), totalAmount: z.number() });
async function session(request: APIRequestContext, role: 'manager' | 'viewer') {
  const email = process.env[`T4F_E2E_${role.toUpperCase()}_EMAIL`];
  const password = process.env.T4F_E2E_PASSWORD;
  if (!email || !password) throw new Error('Execute pelo runner do banco descartável.');
  const response = await request.post(`${base}/auth/login`, { data: { email, password } });
  expect(response.status()).toBe(200);
  const { accessToken } = loginSchema.parse(await response.json());
  return { Authorization: `Bearer ${accessToken}` };
}

test('demonstração usa a base 2027 mesmo com o laboratório histórico disponível', async ({
  page,
}) => {
  const requests: string[] = [];
  page.on('request', (request) => {
    if (request.url().includes('/api/v1/')) requests.push(request.url());
  });
  await page.goto('#/reservas');
  await expect(page.locator('.connection-bar')).toContainText('Base relacional 2027 · EUR');
  await expect(page.locator('.metric-value').first()).toBeVisible();
  await expect(page.getByRole('button', { name: 'Gerenciar reservas', exact: true })).toHaveCount(
    0,
  );
  expect(requests).toEqual([]);
});

test('sessão real é revogada e visualizador não grava no laboratório', async ({ request }) => {
  const headers = await session(request, 'viewer');
  expect((await request.get(`${base}/auth/me`, { headers })).status()).toBe(200);
  const record = bookingSchema.parse(
    await (await request.get(`${base}/bookings/T4F-0001`, { headers })).json(),
  );
  expect(
    (
      await request.patch(`${base}/bookings/T4F-0001`, {
        headers,
        data: { expectedVersion: record.version, totalAmount: record.totalAmount + 1 },
      })
    ).status(),
  ).toBe(403);
  expect((await request.post(`${base}/auth/logout`, { headers })).status()).toBe(204);
  expect((await request.get(`${base}/auth/me`, { headers })).status()).toBe(401);
});

test('gravação real persiste em nova sessão e rejeita versão desatualizada', async ({
  request,
}) => {
  const headers = await session(request, 'manager');
  const url = `${base}/bookings/T4F-0001`;
  const original = bookingSchema.parse(await (await request.get(url, { headers })).json());
  const data = { expectedVersion: original.version, totalAmount: original.totalAmount + 1 };
  expect((await request.patch(url, { headers, data })).status()).toBe(200);
  expect((await request.patch(url, { headers, data })).status()).toBe(409);
  expect((await request.post(`${base}/auth/logout`, { headers })).status()).toBe(204);
  const nextHeaders = await session(request, 'manager');
  const saved = bookingSchema.parse(
    await (await request.get(url, { headers: nextHeaders })).json(),
  );
  expect(saved.totalAmount).toBe(data.totalAmount);
  expect(saved.version).toBeGreaterThan(original.version);
  expect((await request.post(`${base}/auth/logout`, { headers: nextHeaders })).status()).toBe(204);
});
