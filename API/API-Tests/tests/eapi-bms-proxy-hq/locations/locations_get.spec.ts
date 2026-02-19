/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /locations
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT108 (Replaced by 457)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { Locations } from '@interfaces/Locations';
import { errorParameterScenarios, parameterScenarios } from '@data/locations/locations-parameters-scenarios';
import { businessSiteLocationParameter } from '@data/locations/locations-parameters';

test.describe.skip(
  'GET on /locations', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      // FIXME: Update JSON schema first after bug fix
      test.fixme(
        'Response should match the expected schema', { 
          tag: [`@[98578]`],
          annotation: {
            type: 'issue',
            description: 'https://dev.azure.com/WHOHQ/BMSDEVOPS/_workitems/edit/106579',
          }, 
        }, 
        async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnLocations();
          const responseJson: Locations = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('LocationsResponse');
        }
      );

      test(
        'Response "locationUsage" should match the expected "Business Site" locationUsage', { tag: [`@[98579]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnLocations(businessSiteLocationParameter);
          const responseJson: Locations = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].locationUsage).toContain(businessSiteLocationParameter!.locationUsage![0].toUpperCase());
        }
      );

      // TODO: Add tests for all other locationUsage parameters
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnLocations(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnLocations(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
