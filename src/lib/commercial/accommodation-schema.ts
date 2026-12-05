import { z } from 'zod';

export const commercialCategories = ['Econômico', 'Standard', 'Superior'] as const;
export const commercialRouteIds = [
  'sjpp',
  'astorga',
  'sarria',
  'lisboa',
  'porto-central',
  'porto-costa',
  'tui-valenca',
] as const;

const preservedText = (max: number) =>
  z
    .string()
    .min(1)
    .max(max)
    .refine((value) => value.trim().length > 0);

export const accommodationReferenceSchema = z.object({
  id: z.string().trim().min(1).max(80),
  routeId: z.enum(commercialRouteIds),
  city: preservedText(120),
  stage: preservedText(120),
  name: preservedText(160),
  category: z.enum(commercialCategories),
  sourceDocument: preservedText(200),
  sourceReferenceDate: z.iso.date().nullable(),
  status: z.enum(['Sugestão de referência — não verificada', 'Sugestão não verificada']),
});
export type AccommodationReference = z.infer<typeof accommodationReferenceSchema>;

export const documentaryAccommodationSchema = accommodationReferenceSchema.extend({
  routeId: z.enum(['sjpp', 'lisboa']),
  sourceCategory: z.string().min(1).max(160),
  sourceStage: z.number().int().positive(),
  sourceRow: z.number().int().positive(),
  worksheetName: z.string().min(1).max(160),
  sourceSha256: z.string().regex(/^[a-f0-9]{64}$/),
  importedAt: z.iso.date(),
  status: z.literal('Sugestão não verificada'),
});
export type DocumentaryAccommodation = z.infer<typeof documentaryAccommodationSchema>;
