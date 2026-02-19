/**
 * TEST COVERAGE:
 * Endpoints - POST eapi-bms-proxy-hq:
 * 
 * /budgetcheck
 * 
 * Type: Security
 * 
 * PIPELINE STAGE:
 * - Pipeline: Build
 * 
 * ENVIRONMENTS:
 * - DEV
 * - SIT
 * - UAT (Soon)
 * 
 * Logs:
 * INT169 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { regularHeaderSet } from '@data/headers';
import { HttpStatusCode } from '@data/statusCodes';
import { HTTP, HTTPS } from '@data/protocols';
import { BUDGET_CHECK_PAYLOAD } from '@data/budgetcheck/payloads';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';
import { SecurityEndpointDef } from '@interfaces/Endpoint';

const ENDPOINTS: SecurityEndpointDef[] = [
  {
    endpointPath: '/budgetcheck',
    scenarioIds: [
      '110107', '110108', '110109', '110110', '110111', '110112','110118', '110119', '110120', '110121', '110122', '110123',
      '110124', '110125', '110126', '110127', '110128', '110129','110130', '110131', '110132', '110134', '110141', '110145',
      '110146', '110148',
    ],
    missingCorrelationIdScenarioId: '110133',
    redirectScenarioId: '110245',
  },
];

test.describe(
  'POST on /budgetcheck', { tag: ['@v3', '@v4', '@security'] }, () => {
    const negativeAuth = getCompleteHeaderAuthScenarios();

    for (const ep of ENDPOINTS) {
      const idsForEnv = pickForEnvironment(ep.scenarioIds, ACTIVE_ENVIRONMENT) || [];

      if (!idsForEnv.length) {
        console.warn(`[budgetcheck_post_auth] No scenario IDs for ${ep.endpointPath} in ${ACTIVE_ENVIRONMENT}`);
        continue;
      }

      const authScenarios = mapScenarioNamesToIds(idsForEnv, negativeAuth);

      test.describe(`Endpoint: ${ep.endpointPath}`, () => {
        for (const headerScenario of authScenarios) {
          test.describe('Parameterized scenarios', () => {
            test.use({ headerScenario });

            test(`${headerScenario.name}${testCaseId(headerScenario.caseId)} for ${ep.endpointPath}`,
              async ({ apiClient, headersWithUniqueCorrelationId }) => {
                apiClient.eapiBmsProxy
                  .clearHeaders()
                  .withHeaders(headersWithUniqueCorrelationId);

                const response = await apiClient.eapiBmsProxy.postOnBudgetCheck(BUDGET_CHECK_PAYLOAD);

                expect(response.status()).toBe(headerScenario.expectedStatus);
                expect(await response.json()).toEqual({ error: headerScenario.expectedError });
              });
          });
        }

        test(`When "x-correlation-id" is missing for ${ep.endpointPath}, returns 400 error${testCaseId(pickForEnvironment(ep.missingCorrelationIdScenarioId, ACTIVE_ENVIRONMENT))}`,
          async ({ apiClient }) => {
            apiClient.eapiBmsProxy
              .clearHeaders()
              .withHeaders(regularHeaderSet.validHeadersWithoutCorrelationId);

            const response = await apiClient.eapiBmsProxy.postOnBudgetCheck(BUDGET_CHECK_PAYLOAD);

            expect(response.status()).toBe(HttpStatusCode.BadRequest);
            const body = await response.json();
            expect(body).toHaveProperty('errorType', BAD_REQUEST);
            expect(body).toHaveProperty('detail', MISSING_CORRELATION_ID);
          });

        test(`Should handle HTTP 301 redirect correctly for ${ep.endpointPath}${testCaseId(pickForEnvironment(ep.redirectScenarioId, ACTIVE_ENVIRONMENT))}`,
          async ({ apiClient }) => {
            const currentBaseUrl = apiClient.eapiBmsProxy.getBaseUrl();
            const httpBaseUrl = currentBaseUrl.replace(HTTPS, HTTP);
            apiClient.eapiBmsProxy.setBaseUrl(httpBaseUrl);

            const response = await apiClient.eapiBmsProxy.postOnBudgetCheck(BUDGET_CHECK_PAYLOAD);

            expect(response.status()).toBe(HttpStatusCode.MovedPermanently);
            expect(response.headers()['location']).toContain(HTTPS);
          });
      });
    }
  }
);
