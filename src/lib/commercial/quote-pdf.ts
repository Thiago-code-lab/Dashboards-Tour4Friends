import { z } from 'zod';
import { euro, quoteSelectionSchema } from './quote';
import { commercialRoutes } from './catalog';
import { dateLabel } from '../format';

const payloadSchema = z.object({
  customer: z.string().trim().min(1).max(80),
  selection: quoteSelectionSchema,
  days: z.number().int().positive().nullable(),
  unitCents: z.number().int().nonnegative(),
  totalCents: z.number().int().nonnegative(),
});
export type QuotePdfPayload = z.infer<typeof payloadSchema>;

export async function buildQuotePdf(input: QuotePdfPayload): Promise<Uint8Array> {
  const payload = payloadSchema.parse(input);
  if (payload.totalCents !== payload.unitCents * payload.selection.travelers)
    throw new Error('Total do orçamento inconsistente com a quantidade de viajantes.');
  const { jsPDF } = await import('jspdf');
  const pdf = new jsPDF({ compress: true });
  pdf.setProperties({ title: 'Tour4Friends - Orçamento preliminar', author: 'Tour4Friends' });
  pdf.setFillColor(25, 48, 70); pdf.rect(0, 0, 210, 45, 'F');
  pdf.setTextColor(255, 255, 255); pdf.setFontSize(24); pdf.text('Tour4Friends', 20, 23);
  pdf.setFontSize(12); pdf.text('ORÇAMENTO PRELIMINAR | 2027 | EUR', 20, 35);
  pdf.setTextColor(25, 48, 70); pdf.setFontSize(13);
  const route = commercialRoutes.find((row) => row.id === payload.selection.routeId)!;
  const details = [
    `Cliente: ${payload.customer}`, `Caminho ${route.way} - ${route.start}`,
    `Início: ${dateLabel(payload.selection.startDate)}`,
    `Duração: ${payload.days === null ? 'Não informada na base' : `${payload.days} dias`}`,
    `Categoria: ${payload.selection.category}`,
    `Ocupação: ${payload.selection.occupancy === 'duplo' ? 'Dupla' : 'Individual'}`,
    `Viajantes: ${payload.selection.travelers}`, `Valor por pessoa: ${euro(payload.unitCents)}`,
  ];
  let y = 62;
  for (const detail of details) {
    const lines = pdf.splitTextToSize(detail.replace(/[\u0000-\u001f\u007f]/g, ' '), 168) as string[];
    pdf.text(lines, 20, y); y += lines.length * 7 + 5;
  }
  pdf.setFillColor(234, 243, 250); pdf.roundedRect(20, y, 170, 22, 3, 3, 'F');
  pdf.setFontSize(17); pdf.text(`Valor total: ${euro(payload.totalCents)}`, 27, y + 14);
  pdf.setFontSize(10);
  pdf.text(pdf.splitTextToSize('Proposta preliminar com dados simulados da base relacional 2027. Sujeita à confirmação de preços e disponibilidade. Não constitui reserva. Layout provisório: modelo da empresa pendente de fornecimento.', 168), 20, y + 36);
  return new Uint8Array(pdf.output('arraybuffer'));
}

export async function downloadQuotePdf(payload: QuotePdfPayload): Promise<void> {
  const bytes = await buildQuotePdf(payload);
  const url = URL.createObjectURL(new Blob([bytes as BlobPart], { type: 'application/pdf' }));
  const link = document.createElement('a');
  link.href = url; link.download = 'tour4friends-orcamento-2027.pdf'; link.click();
  setTimeout(() => URL.revokeObjectURL(url), 10000);
}
