/**
 * TEST COVERAGE:
 * Endpoints - POST eapi-bms-proxy-hq:
 *
 * /fundcheck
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
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { regularHeaderSet } from '@data/headers';
import { HttpStatusCode } from '@data/statusCodes';
import { HTTP, HTTPS } from '@data/protocols';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';
import { SecurityEndpointDef } from '@interfaces/Endpoint';
import { makeFundCheckPayload } from '@data/fundcheck/payload';

const ENDPOINTS: SecurityEndpointDef[] = [
  {
    endpointPath: '/fundcheck',
    scenarioIds: [
      '122724','122725','122726','122727','122728','122729','122730','122731','122732','122733','122734','122735',
      '122736','122737','122738','122739','122740','122741','122742','122743','122744','122750','122746','122747','122748','122749',
    ],
    missingCorrelationIdScenarioId: '122745',
    redirectScenarioId: '122751',
  },
];

test.describe(
  'POST on /fundcheck', { tag: ['@v3', '@v4', '@security'] }, () => {
    const negativeAuth = getCompleteHeaderAuthScenarios();

    for (const ep of ENDPOINTS) {
      const idsForEnv = pickForEnvironment(ep.scenarioIds, ACTIVE_ENVIRONMENT) || [];

      if (!idsForEnv.length) {
        console.warn(`[fundcheck_auth.spec.ts] No scenario IDs for ${ep.endpointPath} in ${ACTIVE_ENVIRONMENT}`);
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

                const payload = makeFundCheckPayload();

                const response = await apiClient.eapiBmsProxy.postOnFundCheck(payload);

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

            const payload = makeFundCheckPayload();
            const response = await apiClient.eapiBmsProxy.postOnFundCheck(payload);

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

            const payload = makeFundCheckPayload();
            const response = await apiClient.eapiBmsProxy.postOnFundCheck(payload);

            expect(response.status()).toBe(HttpStatusCode.MovedPermanently);
            expect(response.headers()['location']).toContain(HTTPS);
          });
      });
    }
  }
);
