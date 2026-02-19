/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /perdiemrates
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT476
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { PerdiemratesResponse } from '@interfaces/Perdiemrates';
import { errorParameterScenarios, parameterScenarios } from '@data/perdiemrates/perdiemrates-parameters-scenarios';

test.describe.skip(
  'GET on /perdiemrates', { tag: ['@v3', '@v4', '@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[112922]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnPerdiemrates();
          const responseJson: PerdiemratesResponse = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('pdratesResponse');
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnPerdiemrates(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnPerdiemrates(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);