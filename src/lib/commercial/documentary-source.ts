import { z } from 'zod';
import rawSource from './data/T4F_fontes_para_Codex_2027.json';
import { commercialCategories, commercialRouteIds } from './accommodation-schema';

const text = z
  .string()
  .min(1)
  .max(500)
  .refine((value) => value.trim().length > 0);
const distance = z.number().finite().nonnegative().max(10000);
export const sourceCategoryMapping: Readonly<
  Record<string, (typeof commercialCategories)[number]>
> = {
  '1. Superior (Ótima/Premium)': 'Superior',
  '2. Standard (Boa/Conforto)': 'Standard',
  '3. Econômico (Alternativa/Suíte)': 'Econômico',
  '1. Sugestão Ótima (Premium/Boutique)': 'Superior',
  '2. Sugestão Boa (Conforto)': 'Standard',
  '3. Sugestão Boa/Alternativa (Suíte)': 'Econômico',
};

const suggestionSchema = z
  .strictObject({
    sourceCategory: text,
    proposedCommercialCategory: z.enum(commercialCategories),
    name: z
      .string()
      .min(1)
      .max(160)
      .refine((value) => value.trim().length > 0),
    verificationStatus: z.literal('não verificado'),
  })
  .refine(
    (suggestion) =>
      Object.hasOwn(sourceCategoryMapping, suggestion.sourceCategory) &&
      sourceCategoryMapping[suggestion.sourceCategory] === suggestion.proposedCommercialCategory,
    { message: 'Correspondência de categoria não reconhecida na fonte.' },
  );

const stageSchema = z
  .strictObject({
    sequence: z.number().int().positive(),
    sourceRow: z.number().int().min(2),
    startCityOriginal: text,
    endCityOriginal: text,
    distanceKm: distance,
    altimetryOriginal: text,
    difficultyOriginal: text,
    suggestedAccommodations: z.array(suggestionSchema).length(3),
  })
  .refine(
    (stage) =>
      new Set(stage.suggestedAccommodations.map((entry) => entry.proposedCommercialCategory))
        .size === 3,
    { message: 'Categorias repetidas na etapa.' },
  );

const spreadsheetSchema = z
  .strictObject({
    way: z.enum(['Caminho Francês', 'Caminho Português']),
    source: text,
    sha256: z.string().regex(/^[a-f0-9]{64}$/),
    worksheetName: text,
    stages: z.array(stageSchema).min(1).max(366),
    declaredSourceStatus: text,
    doNotInferPackageLength: z.literal(true),
  })
  .superRefine((route, context) => {
    route.stages.forEach((stage, index) => {
      if (stage.sequence !== index + 1 || stage.sourceRow !== index + 2)
        context.addIssue({
          code: 'custom',
          message: 'Ordem ou linha de origem inconsistente.',
          path: ['stages', index],
        });
    });
  });

const euros = z.number().int().nonnegative().max(1000000);
const commercialSchema = z.strictObject({
  routeId: z.enum(commercialRouteIds),
  label: text,
  stages: z.number().int().positive(),
  days: z.number().int().positive(),
  distanceKm: distance,
  superiorIndividualEUR: euros,
  superiorDoubleEUR: euros,
  standardIndividualEUR: euros,
  standardDoubleEUR: euros,
});

export const documentaryBundleSchema = z
  .strictObject({
    schemaVersion: z.literal(1),
    purpose: text,
    commercialSource: z.strictObject({
      filename: text,
      sourceDate: z.iso.date(),
      sourcePage: z.number().int().positive(),
      seasonMonths: z.array(z.number().int().min(1).max(12)).min(1).max(12),
      currency: z.literal('EUR'),
      modality: z.literal('caminhada autoguiada'),
      pricesArePerPerson: z.literal(true),
      lisboaWalkingPriceStatus: z.literal('não informado'),
      economicoPriceStatus: z.literal('não informado'),
    }),
    commercial: z.array(commercialSchema).length(6),
    sourceSpreadsheetRoutes: z.strictObject({ sjpp: spreadsheetSchema, lisboa: spreadsheetSchema }),
    cautions: z.array(text).min(1),
  })
  .superRefine((bundle, context) => {
    if (
      bundle.sourceSpreadsheetRoutes.sjpp.stages.length !== 34 ||
      bundle.sourceSpreadsheetRoutes.lisboa.stages.length !== 26
    )
      context.addIssue({
        code: 'custom',
        message: 'O insumo deve preservar 34 etapas de SJPP e 26 de Lisboa.',
      });
    const expected = ['astorga', 'sarria', 'porto-central', 'porto-costa', 'sjpp', 'tui-valenca'];
    if (
      new Set(bundle.commercial.map((entry) => entry.routeId)).size !== 6 ||
      expected.some((id) => !bundle.commercial.some((entry) => entry.routeId === id))
    )
      context.addIssue({ code: 'custom', message: 'Partidas comerciais ausentes ou repetidas.' });
  });

export const documentaryBundle = documentaryBundleSchema.parse(rawSource);
export const documentaryImport = {
  filename: 'T4F_fontes_para_Codex_2027.json',
  sha256: 'b389444a8973ea800b905bf684558ffc88da60fe9686735e5ddd946f36fb5752',
  importedAt: '2026-11-14',
} as const;
export type ReferenceStage = z.infer<typeof stageSchema>;
export type ReferenceRouteId = keyof typeof documentaryBundle.sourceSpreadsheetRoutes;
