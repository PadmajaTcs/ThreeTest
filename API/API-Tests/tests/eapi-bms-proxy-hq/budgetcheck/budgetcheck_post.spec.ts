/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /budgetcheck
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT169
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { BudgetCheck } from '@interfaces/BudgetCheck';
import { BUDGET_CHECK_PAYLOAD } from '@data/budgetcheck/payloads';
import { errorParameterScenarios } from '@data/budgetcheck/budgetcheck-parameter-scenarios';

test.describe.skip(
  'POST on /budgetcheck', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[109965]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.postOnBudgetCheck(BUDGET_CHECK_PAYLOAD);
          const responseJson: BudgetCheck = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('budgetCheckResponse');
        }
      );

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.postOnBudgetCheck(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);