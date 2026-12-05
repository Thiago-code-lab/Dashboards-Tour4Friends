import type { DocumentaryAccommodation } from './accommodation-schema';
import type { DocumentedItinerary, OperationalDay } from './operational';
import { operationalItineraries } from './operational-data';
import { accommodationReferences, referenceItineraries } from './reference-data';
import type { ReferenceStage } from './documentary-source';

export interface AccommodationStageMatch {
  operationalStage: number;
  sourceStage: number;
  basis: string;
}

function cityKey(city: string): string {
  return city
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .trim()
    .toLocaleLowerCase('pt-BR');
}

export function stagesCorrespond(day: OperationalDay, stage: ReferenceStage): boolean {
  return (
    day.activities.includes('caminhada') &&
    day.startCity !== null &&
    day.endCity !== null &&
    day.distanceKm !== null &&
    Math.round(day.distanceKm * 1000) === Math.round(stage.distanceKm * 1000) &&
    cityKey(day.startCity) === cityKey(stage.startCityOriginal) &&
    cityKey(day.endCity) === cityKey(stage.endCityOriginal)
  );
}

export function matchFrenchStages(route: DocumentedItinerary): AccommodationStageMatch[] {
  if (route.routeId !== 'astorga' && route.routeId !== 'sarria') return [];
  const stages = referenceItineraries.find((entry) => entry.routeId === 'sjpp')!.stages;
  return route.days.flatMap((day) => {
    const candidates = stages.filter((stage) => stagesCorrespond(day, stage));
    return candidates.length === 1
      ? [
          {
            operationalStage: day.walkingStage!,
            sourceStage: candidates[0].sequence,
            basis:
              'Início, destino e distância coincidem; normalização apenas de acentos, caixa e espaços externos.',
          },
        ]
      : [];
  });
}

export interface AccommodationOption {
  reference: DocumentaryAccommodation;
  stageNumber: number;
  linkedOperationalRouteId: string | null;
}

export function accommodationOptions(routeId: string): AccommodationOption[] {
  if (routeId === 'sjpp' || routeId === 'lisboa')
    return accommodationReferences
      .filter((entry) => entry.routeId === routeId)
      .map((reference) => ({
        reference,
        stageNumber: reference.sourceStage,
        linkedOperationalRouteId: null,
      }));
  const route = operationalItineraries.find((entry) => entry.routeId === routeId);
  if (!route || route.status !== 'documented') return [];
  const matches = new Map(
    matchFrenchStages(route).map((entry) => [entry.sourceStage, entry.operationalStage]),
  );
  return accommodationReferences.flatMap((reference) => {
    const stageNumber =
      reference.routeId === 'sjpp' ? matches.get(reference.sourceStage) : undefined;
    return stageNumber === undefined
      ? []
      : [{ reference, stageNumber, linkedOperationalRouteId: routeId }];
  });
}
