/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /genericworktag
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT107 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { GenericWorktag } from '@interfaces/GenericWorktag';
import { errorParameterScenarios, parameterScenarios } from '@data/genericworktag/genericworktag-parameter-scenarios';
import { expenseItemWorktagTypeIdParameter, WorktagTypes } from '@data/genericworktag/genericworktag-parameters';

test.describe.skip(
  'GET on /genericworktag', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[99151]`] }, 
        async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericWorktag(expenseItemWorktagTypeIdParameter);
          const responseJson: GenericWorktag = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('GenericWorktag');
        }
      );

      test(
        'Response "worktagType" should match the expected "worktagTypeId"', { tag: [`@[99152]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericWorktag(expenseItemWorktagTypeIdParameter);
          const responseJson: GenericWorktag = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].worktagType).toContain(WorktagTypes.ExpenseItem);
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericWorktag(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalPages).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericWorktag(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
