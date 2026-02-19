/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /genericpositions
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT129 (Replaced by 366)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { validLastFunctionallyUpdatedParameter } from '@data/genericpositions/genericpositions-parameters';
import { errorParameterScenarios, parameterScenarios } from '@data/genericpositions/genericpositions-parameters-scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { GenericPositions } from '@interfaces/GenericPositions';

test.describe.skip(
  'GET on /genericpositions', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98535]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericPositions(validLastFunctionallyUpdatedParameter);
          const responseJson: GenericPositions = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('GenericPositionsResponse');
        }
      );

      test(
        'Response "positionStatus" should match the expected "filled" staffingStatus', { tag: [`@[98536]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericPositions(validLastFunctionallyUpdatedParameter);
          const responseJson: GenericPositions = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].positionStatus).toMatch(new RegExp(validLastFunctionallyUpdatedParameter!.staffingStatus as unknown as string, 'i'));
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericPositions(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericPositions(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);