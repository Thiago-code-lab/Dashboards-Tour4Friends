import { documentaryBundle, documentaryImport } from './documentary-source';

export interface CommercialItineraryReference {
  source: string;
  durationDays: number | null;
  walkingStages: number | null;
  distanceKm: number | null;
}

export const commercialMetricSource = {
  document: documentaryBundle.commercialSource.filename,
  page: documentaryBundle.commercialSource.sourcePage,
  documentDate: documentaryBundle.commercialSource.sourceDate,
  provenance: `Transcrição documental fornecida em ${documentaryImport.filename}; PDF original não conferido diretamente`,
} as const;

const date = commercialMetricSource.documentDate.split('-').reverse().join('/');
const source = `${commercialMetricSource.document}, p. ${commercialMetricSource.page}, de ${date}`;

export const commercialItineraryReferences: Readonly<Record<string, CommercialItineraryReference>> =
  Object.fromEntries(
    documentaryBundle.commercial.map((entry) => [
      entry.routeId,
      {
        source,
        durationDays: entry.days,
        walkingStages: entry.stages,
        distanceKm: entry.distanceKm,
      },
    ]),
  );

export const commercialItineraryReference: CommercialItineraryReference = {
  source,
  durationDays: null,
  walkingStages: null,
  distanceKm: null,
};

export function getCommercialItineraryReference(routeId: string): CommercialItineraryReference {
  return Object.hasOwn(commercialItineraryReferences, routeId)
    ? commercialItineraryReferences[routeId]
    : commercialItineraryReference;
}
