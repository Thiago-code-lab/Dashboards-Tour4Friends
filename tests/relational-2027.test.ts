import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { validateDataset } from '../src/lib/validation/dataset';
import { analyze, DEFAULT_FILTERS } from '../src/lib/analytics/metrics';
import { cityAvailability } from '../src/lib/route-map';
import { customerQuote, relationalUnitPrice } from '../src/lib/commercial/relational';
import { buildQuotePdf } from '../src/lib/commercial/quote-pdf';
import type { QuoteSelection } from '../src/lib/commercial/quote';
import Papa from 'papaparse';
import { importBookingsCsv } from '../src/lib/csv';
import { buildInsights } from '../src/lib/analytics/insights';

const data = validateDataset(JSON.parse(readFileSync('public/data/relational-2027.json', 'utf8')));
const filters = { ...DEFAULT_FILTERS, start: '2027-01-01', end: '2027-12-31' };

describe('Base relacional 2027', () => {
  it('reimporta quartos e ocupação sem alterar reservas relacionais', () => {
    const rows = data.bookings.map((booking) => ({
      ...booking,
      travelerIds: booking.travelerIds.join('|'),
    }));
    const csv = Papa.unparse(rows, { delimiter: ';' });
    expect(importBookingsCsv(csv, data).bookings).toEqual(data.bookings);
    const invalid = Papa.unparse([{ ...rows[0], roomCount: 1.5 }], { delimiter: ';' });
    expect(() => importBookingsCsv(invalid, data)).toThrow('roomCount');
  });

  it('gera narrativas comerciais sem métricas removidas', () => {
    const insights = buildInsights(analyze(data, filters));
    expect(insights).toHaveLength(3);
    expect(JSON.stringify(insights)).not.toMatch(/NPS|satisfação|receita|custo|margem|alertas/i);
  });
  it('valida os vínculos, preserva os valores em EUR e a duração ausente', () => {
    expect(data.metadata.currency).toBe('EUR');
    expect(data.routes).toHaveLength(7);
    expect(data.bookings).toHaveLength(20);
    expect(data.routes.find((route) => route.id === 'ROT-004')?.days).toBeNull();
    const view = analyze(data, filters);
    expect(view.totalRevenue).toBe(
      data.bookings
        .filter((row) => row.status === 'confirmed')
        .reduce((total, row) => total + row.totalAmount, 0),
    );
    expect(view.confirmed.some((row) => ['RES-013', 'RES-014'].includes(row.id))).toBe(false);
  });

  it('separa capacidade por saída, sem somar inventário entre datas', () => {
    const view = analyze(data, filters);
    const slot = view.allocations[0];
    const selected = cityAvailability(view, slot.routeId, slot.locality, slot.departureId);
    expect(selected.length).toBeGreaterThan(0);
    expect(selected.every((row) => row.departureId === slot.departureId)).toBe(true);
    expect(cityAvailability(view, 'ROT-004', 'Lisboa', '')).toEqual([]);
    const fallback = view.allocations.find(
      (row) => row.category === 'Premium' && row.partnerCategory === 'Conforto',
    );
    expect(fallback).toBeDefined();
    expect(fallback!.committed).toBeGreaterThan(0);
  });

  it('preenche o cliente pela reserva mais recente e usa a tarifa relacional', () => {
    const selection = customerQuote(data, 'CLI-001') as QuoteSelection;
    const booking = data.bookings
      .filter((row) => row.customerId === 'CLI-001')
      .sort((a, b) => b.bookedAt.localeCompare(a.bookedAt))[0];
    expect(selection.travelers).toBe(booking.travelerIds.length);
    expect(relationalUnitPrice(data, selection)).toBeGreaterThan(0);
    expect(relationalUnitPrice(data, { ...selection, routeId: 'lisboa' })).toBeNull();
    expect(customerQuote(data, 'inexistente')).toEqual({});
  });

  it('gera PDF com valores consistentes e rejeita total adulterado', async () => {
    const selection = customerQuote(data, 'CLI-001') as QuoteSelection;
    const unitCents = relationalUnitPrice(data, selection)!;
    const payload = {
      customer: 'Cliente de teste',
      selection,
      days: 40,
      unitCents,
      totalCents: unitCents * selection.travelers,
    };
    const bytes = await buildQuotePdf(payload);
    expect(new TextDecoder().decode(bytes.slice(0, 5))).toBe('%PDF-');
    await expect(buildQuotePdf({ ...payload, totalCents: 1 })).rejects.toThrow('inconsistente');
  });
});
