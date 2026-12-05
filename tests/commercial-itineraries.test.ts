import { describe, expect, it } from 'vitest';
import {
  commercialItineraryReferences,
  commercialMetricSource,
  getCommercialItineraryReference,
} from '../src/lib/commercial/commercial-itineraries';
import { operationalItineraries } from '../src/lib/commercial/operational-data';
import { compareItineraries, type DocumentedItinerary } from '../src/lib/commercial/operational';
import { documentedPrice } from '../src/lib/commercial/catalog';

describe('comparação com a transcrição comercial de 2027', () => {
  it.each([
    ['astorga', 17, 12, 263],
    ['sarria', 10, 5, 118],
    ['porto-central', 17, 12, 250],
    ['porto-costa', 17, 12, 270],
    ['sjpp', 39, 32, 785],
    ['tui-valenca', 11, 6, 122],
  ])(
    'preserva as métricas comerciais de %s',
    (routeId, durationDays, walkingStages, distanceKm) => {
      expect(getCommercialItineraryReference(String(routeId))).toMatchObject({
        durationDays,
        walkingStages,
        distanceKm,
      });
      expect(commercialMetricSource).toMatchObject({ page: 1, documentDate: '2026-11-10' });
      expect(commercialMetricSource.provenance).toContain('Transcrição');
    },
  );

  it.each(['astorga', 'sarria', 'porto-central', 'porto-costa'])(
    'registra diferenças de dias e quilômetros, mantendo a contagem de etapas de %s',
    (routeId) => {
      const route = operationalItineraries.find(
        (entry) => entry.routeId === routeId,
      ) as DocumentedItinerary;
      const original = JSON.stringify([route, commercialItineraryReferences]);
      const issues = compareItineraries(route);
      expect(issues).toHaveLength(2);
      expect(issues.every((issue) => issue.kind === 'divergence')).toBe(true);
      expect(issues.some((issue) => issue.message.startsWith('Duração (dias)'))).toBe(true);
      expect(issues.some((issue) => issue.message.startsWith('Distância de caminhada (km)'))).toBe(
        true,
      );
      expect(issues.every((issue) => issue.message.includes('10/11/2026'))).toBe(true);
      expect(JSON.stringify([route, commercialItineraryReferences])).toBe(original);
    },
  );

  it('não transforma totais comerciais em um roteiro operacional ausente', () => {
    for (const routeId of ['sjpp', 'tui-valenca', 'lisboa']) {
      const route = operationalItineraries.find((entry) => entry.routeId === routeId)!;
      expect(route.status).toBe('pending');
      expect(compareItineraries(route).every((issue) => issue.kind === 'pending')).toBe(true);
    }
    expect(getCommercialItineraryReference('sjpp').walkingStages).toBe(32);
    expect(getCommercialItineraryReference('tui-valenca').walkingStages).toBe(6);
  });

  it.each(['lisboa', 'unknown', 'constructor', '__proto__'])(
    'mantém métricas desconhecidas nulas para %s',
    (routeId) => {
      expect(getCommercialItineraryReference(routeId)).toMatchObject({
        durationDays: null,
        walkingStages: null,
        distanceKm: null,
      });
    },
  );

  it('preserva as tarifas existentes e mantém Lisboa sem orçamento comercial', () => {
    expect(documentedPrice('sarria', 'Standard', 'individual', '2027-05-10')).toBe(153000);
    expect(documentedPrice('lisboa', 'Standard', 'individual', '2027-05-10')).toBeNull();
    expect(documentedPrice('sarria', 'Econômico', 'individual', '2027-05-10')).toBeNull();
  });
});
