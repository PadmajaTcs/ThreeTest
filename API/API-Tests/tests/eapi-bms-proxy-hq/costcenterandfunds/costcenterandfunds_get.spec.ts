/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /costcenterandfunds
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT328 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { CostCenterAndFunds } from '@interfaces/CostCenterAndFunds';
import { parameterScenarios } from '@data/costcenterandfunds/costcenterandfunds-parameters-scenarios';

test.describe.skip(
  'GET on /costcenterandfunds', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[108860]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnCostCenterAndFunds();
          const responseJson: CostCenterAndFunds = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('costCenterAndFundsResponse');
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnCostCenterAndFunds(parameterScenario.parameters as any);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }
    });
  }
);