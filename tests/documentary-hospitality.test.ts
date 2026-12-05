import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import rawBundle from '../src/lib/commercial/data/T4F_fontes_para_Codex_2027.json';
import {
  documentaryBundle,
  documentaryBundleSchema,
  documentaryImport,
  sourceCategoryMapping,
} from '../src/lib/commercial/documentary-source';
import {
  accommodationReferences,
  referenceItineraries,
  summarizeReference,
} from '../src/lib/commercial/reference-data';
import {
  accommodationOptions,
  matchFrenchStages,
  stagesCorrespond,
} from '../src/lib/commercial/accommodation-matching';
import { operationalItineraries } from '../src/lib/commercial/operational-data';
import { commercialRoutes } from '../src/lib/commercial/catalog';
import type { DocumentedItinerary } from '../src/lib/commercial/operational';

const documented = (routeId: string) =>
  operationalItineraries.find((entry) => entry.routeId === routeId) as DocumentedItinerary;

describe('importação documental de etapas e hospedagens', () => {
  it('preserva a cópia integral do JSON fornecido e sua identidade', () => {
    const bytes = readFileSync(
      new URL('../src/lib/commercial/data/T4F_fontes_para_Codex_2027.json', import.meta.url),
    );
    expect(createHash('sha256').update(bytes).digest('hex')).toBe(documentaryImport.sha256);
    expect(documentaryBundle).toEqual(rawBundle);
    expect(referenceItineraries.map((route) => [route.routeId, route.stages.length])).toEqual([
      ['sjpp', 34],
      ['lisboa', 26],
    ]);
  });

  it('preserva 180 sugestões, inclusive repetições de nome, com categorias e origem completas', () => {
    const sourceSuggestions = referenceItineraries.flatMap((route) =>
      route.stages.flatMap((stage) => stage.suggestedAccommodations),
    );
    expect(accommodationReferences).toHaveLength(180);
    expect(accommodationReferences.map((entry) => entry.name)).toEqual(
      sourceSuggestions.map((entry) => entry.name),
    );
    expect(accommodationReferences.map((entry) => entry.sourceCategory)).toEqual(
      sourceSuggestions.map((entry) => entry.sourceCategory),
    );
    expect(new Set(accommodationReferences.map((entry) => entry.id)).size).toBe(180);
    for (const reference of accommodationReferences) {
      const route = documentaryBundle.sourceSpreadsheetRoutes[reference.routeId];
      expect(reference.category).toBe(sourceCategoryMapping[reference.sourceCategory]);
      expect(reference.sourceDocument).toBe(route.source);
      expect(reference.sourceSha256).toBe(route.sha256);
      expect(reference.worksheetName).toBe(route.worksheetName);
      expect(reference.sourceRow).toBe(route.stages[reference.sourceStage - 1].sourceRow);
      expect(reference.sourceReferenceDate).toBeNull();
      expect(reference.status).toBe('Sugestão não verificada');
      expect(reference).not.toHaveProperty('price');
      expect(reference).not.toHaveProperty('availability');
    }
    expect(accommodationReferences.filter((entry) => entry.category === 'Econômico')).toHaveLength(
      60,
    );
    expect(accommodationReferences.filter((entry) => entry.category === 'Standard')).toHaveLength(
      60,
    );
    expect(accommodationReferences.filter((entry) => entry.category === 'Superior')).toHaveLength(
      60,
    );
  });

  it.each([
    'count',
    'sequence',
    'source-row',
    'negative-km',
    'category',
    'duplicate-category',
    'verified',
    'blank-name',
    'missing-source',
    'commercial-duplicate',
    'version',
  ])('rejeita dados externos malformados: %s', (scenario) => {
    const bundle = structuredClone(rawBundle);
    const stages = bundle.sourceSpreadsheetRoutes.sjpp.stages;
    if (scenario === 'count') stages.pop();
    if (scenario === 'sequence') stages[0].sequence = 2;
    if (scenario === 'source-row') stages[0].sourceRow = 0;
    if (scenario === 'negative-km') stages[0].distanceKm = -1;
    if (scenario === 'category')
      stages[0].suggestedAccommodations[2].proposedCommercialCategory = 'Superior';
    if (scenario === 'duplicate-category')
      stages[0].suggestedAccommodations[2] = stages[0].suggestedAccommodations[1];
    if (scenario === 'verified')
      stages[0].suggestedAccommodations[0].verificationStatus = 'verificado';
    if (scenario === 'blank-name') stages[0].suggestedAccommodations[0].name = ' ';
    if (scenario === 'missing-source') bundle.sourceSpreadsheetRoutes.sjpp.sha256 = '';
    if (scenario === 'commercial-duplicate') bundle.commercial[0] = bundle.commercial[1];
    if (scenario === 'version') bundle.schemaVersion = 2;
    expect(documentaryBundleSchema.safeParse(bundle).success).toBe(false);
  });

  it('mantém 60 etapas de referência separadas dos dias operacionais e dos pacotes', () => {
    expect(referenceItineraries.map(summarizeReference)).toEqual([
      { stages: 34, distanceKm: 777.7 },
      { stages: 26, distanceKm: 611.4 },
    ]);
    expect(
      referenceItineraries.every(
        (route) => route.kind === 'spreadsheet-reference' && route.documentDate === null,
      ),
    ).toBe(true);
    for (const route of referenceItineraries) {
      expect(route).not.toHaveProperty('days');
      expect(route).not.toHaveProperty('durationDays');
      expect(operationalItineraries.find((entry) => entry.routeId === route.routeId)?.status).toBe(
        'pending',
      );
    }
    expect(operationalItineraries.filter((route) => route.status === 'documented')).toHaveLength(4);
  });

  it('confere preços e vigência do JSON sem sobrescrever as tarifas da Implementação 01', () => {
    expect(documentaryBundle.commercialSource.seasonMonths).toEqual([5, 6, 9, 10]);
    for (const source of documentaryBundle.commercial) {
      const catalog = commercialRoutes.find((route) => route.id === source.routeId)!;
      expect(catalog.rates).toEqual({
        Superior: [source.superiorIndividualEUR, source.superiorDoubleEUR],
        Standard: [source.standardIndividualEUR, source.standardDoubleEUR],
      });
    }
    expect(commercialRoutes.find((route) => route.id === 'lisboa')?.rates).toBeNull();
  });
});

describe('correspondência conservadora entre etapas', () => {
  it('reutiliza somente etapas com ambos os extremos e distância documentados coincidentes', () => {
    expect(
      matchFrenchStages(documented('astorga')).map((match) => [
        match.operationalStage,
        match.sourceStage,
      ]),
    ).toEqual([
      [1, 23],
      [2, 24],
      [3, 25],
      [7, 29],
      [8, 30],
    ]);
    expect(
      matchFrenchStages(documented('sarria')).map((match) => [
        match.operationalStage,
        match.sourceStage,
      ]),
    ).toEqual([[1, 30]]);
    expect(accommodationOptions('astorga')).toHaveLength(15);
    expect(accommodationOptions('sarria')).toHaveLength(3);
    expect(
      accommodationOptions('sarria').every(
        (option) =>
          option.reference.routeId === 'sjpp' &&
          option.reference.sourceStage === 30 &&
          option.stageNumber === 1,
      ),
    ).toBe(true);
    expect(accommodationReferences).toHaveLength(180); // Associations do not duplicate source records.
  });

  it('não associa hotéis por cidade de destino isolada, aproximação textual ou distância divergente', () => {
    const day = documented('astorga').days[2];
    const reference = documentaryBundle.sourceSpreadsheetRoutes.sjpp.stages[22];
    expect(stagesCorrespond(day, reference)).toBe(true); // Foncebadon / Foncebadón.
    expect(stagesCorrespond({ ...day, startCity: 'Outra cidade' }, reference)).toBe(false);
    expect(stagesCorrespond({ ...day, distanceKm: 25.9 }, reference)).toBe(false);
    expect(stagesCorrespond({ ...day, distanceKm: null }, reference)).toBe(false);
    expect(
      stagesCorrespond({ ...day, activities: ['transporte'], walkingStage: null }, reference),
    ).toBe(false);
    expect(
      stagesCorrespond(
        documented('sarria').days[3],
        documentaryBundle.sourceSpreadsheetRoutes.sjpp.stages[30],
      ),
    ).toBe(false); // Reis / Rei needs review.
  });

  it.each(['porto-central', 'porto-costa', 'tui-valenca', 'unknown'])(
    'mantém sugestões não associadas para %s',
    (routeId) => expect(accommodationOptions(routeId)).toEqual([]),
  );

  it('permite consultar todas as sugestões das duas planilhas sem atribuição operacional', () => {
    expect(accommodationOptions('sjpp')).toHaveLength(102);
    expect(accommodationOptions('lisboa')).toHaveLength(78);
    expect(
      accommodationOptions('lisboa').every((option) => option.linkedOperationalRouteId === null),
    ).toBe(true);
  });
});
