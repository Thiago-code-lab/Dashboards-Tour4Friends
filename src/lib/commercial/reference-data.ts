import { documentaryAccommodationSchema } from './accommodation-schema';
import { documentaryBundle, documentaryImport, type ReferenceRouteId } from './documentary-source';

export const referenceRouteIds: readonly ReferenceRouteId[] = ['sjpp', 'lisboa'];
export const referenceItineraries = referenceRouteIds.map((routeId) => ({
  routeId,
  kind: 'spreadsheet-reference' as const,
  ...documentaryBundle.sourceSpreadsheetRoutes[routeId],
  documentDate: null,
}));

export const accommodationReferences = referenceItineraries.flatMap((route) =>
  route.stages.flatMap((stage) =>
    stage.suggestedAccommodations.map((suggestion, index) =>
      documentaryAccommodationSchema.parse({
        id: `${route.routeId}-${stage.sequence}-${index + 1}`,
        routeId: route.routeId,
        city: stage.endCityOriginal,
        stage: `${stage.sequence}. ${stage.startCityOriginal} → ${stage.endCityOriginal}`,
        name: suggestion.name,
        category: suggestion.proposedCommercialCategory,
        sourceCategory: suggestion.sourceCategory,
        sourceDocument: route.source,
        sourceReferenceDate: null,
        sourceStage: stage.sequence,
        sourceRow: stage.sourceRow,
        worksheetName: route.worksheetName,
        sourceSha256: route.sha256,
        importedAt: documentaryImport.importedAt,
        status: 'Sugestão não verificada',
      }),
    ),
  ),
);

export function summarizeReference(route: (typeof referenceItineraries)[number]) {
  return {
    stages: route.stages.length,
    distanceKm:
      route.stages.reduce((meters, stage) => meters + Math.round(stage.distanceKm * 1000), 0) /
      1000,
  };
}
