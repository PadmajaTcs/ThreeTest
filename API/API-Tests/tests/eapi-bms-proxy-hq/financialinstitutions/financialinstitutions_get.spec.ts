/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /financialinstitutions
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT294 (AA+: Cancelled)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios, parameterScenarios } from '@data/financialinstitutions/financialinstitutions-parameters-scenarios';
import { FinancialInstitutions } from '@interfaces/FinancialInstitutions';

// FIXME: Decommissioned
test.describe.fixme(
  'GET on /financialinstitutions', { 
    tag: ['@v3', '@v4','@functional'], 
    annotation: {
      type: 'issue',
      description: 'https://dev.azure.com/WHOHQ/BMSDEVOPS/_workitems/edit/105616',
    },
  }, () => {
    test.describe('Response Structure Tests', () => {

      test(
        'Response should match the expected schema', { tag: [`@[98760]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnFinancialInstitutions();
          const responseJson: FinancialInstitutions = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('financialInstitutions');
        }
      );
    });

    test.describe('Response Parameters Tests', () => {

      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnFinancialInstitutions(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnFinancialInstitutions(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
