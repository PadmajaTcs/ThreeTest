/**
 * TEST COVERAGE:
 * Endpoint: POST papi-sfplatformevent /wrapper/*
 * Type: Security
 *
 * PIPELINE STAGE:
 * - Pipeline: Build
 *
 * ENVIRONMENTS:
 * - DEV
 * - SIT
 *
 * Notes:
 * - No @dev/@sit/@uat tags. Environment is selected via Environment variable.
 * - Azure Test Plans maps runs to DEV/SIT/UAT via Configuration (use ADO_CONFIG_ID).
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { regularHeaderSet } from '@data/headers';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { HTTP, HTTPS } from '@data/protocols';
import { SecurityEndpointDef } from '@interfaces/Endpoint';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';

const platformEventSecurityEndpoints: SecurityEndpointDef[] = [
  { 
    endpointPath: '/simulateeventspm', 
    scenarioIds: ['123816','123817','123818','123819','123820','123821','123822','123823','123824','123825','123826','123827',
      '123828','123829','123830','123831','123832','123833','123834','123835','123836','123842','123838','123839','123840','123841'],
    missingCorrelationIdScenarioId: '123837',
    redirectScenarioId: '123843'
  }
];


function registerPlatformEventSecuritySuite(endpoints: SecurityEndpointDef[]) {
  const negativeAuthScenarios = getCompleteHeaderAuthScenarios();

  for (const ep of endpoints) {
    const idsForEnv = pickForEnvironment(ep.scenarioIds, ACTIVE_ENVIRONMENT);
    if (!idsForEnv || idsForEnv.length === 0) {
      test.describe.skip(`Endpoint: ${ep.endpointPath} (no scenarios to run for ${ACTIVE_ENVIRONMENT})`,
        () => {});
      continue;
    }

    const scenariosForEnv = mapScenarioNamesToIds(idsForEnv, negativeAuthScenarios);
    const missingCorrelationCaseId = pickForEnvironment(ep.missingCorrelationIdScenarioId, ACTIVE_ENVIRONMENT);
    const redirectCaseId = pickForEnvironment(ep.redirectScenarioId, ACTIVE_ENVIRONMENT);

    test.describe(`Endpoint: ${ep.endpointPath}`, () => {
      for (const headerScenario of scenariosForEnv) {
        test.describe('Parameterized scenarios', () => {
          test.use({ headerScenario });

          test(`${headerScenario.name}${testCaseId(headerScenario.caseId)} for ${ep.endpointPath}`, async ({
            apiClient,
            headersWithUniqueCorrelationId,
          }) => {
            apiClient.papiSalesforcePlatformEvents.clearHeaders().withHeaders(headersWithUniqueCorrelationId);

            const response = await apiClient.papiSalesforcePlatformEvents.postPlatformEventProxy(ep.endpointPath);
            const body = await response.json();

            expect(response.status()).toBe(headerScenario.expectedStatus);
            expect(body).toMatchObject({ error: headerScenario.expectedError });
          });
        });
      }

      if (missingCorrelationCaseId) {
        test(`When "x-correlation-id" header is missing, then it should return 400 error${testCaseId(missingCorrelationCaseId)} for ${ep.endpointPath}`, async ({
          apiClient,
        }) => {
          apiClient.papiSalesforcePlatformEvents
            .clearHeaders()
            .withHeaders(regularHeaderSet.validHeadersWithoutCorrelationId);

          const response = await apiClient.papiSalesforcePlatformEvents.postPlatformEventProxy(ep.endpointPath);
          const body = await response.json();

          expect(response.status()).toBe(HttpStatusCode.BadRequest);
          expect(body).toMatchObject({
            errorType: BAD_REQUEST,
            detail: MISSING_CORRELATION_ID,
          });
        });
      }

      if (redirectCaseId) {
        test(`HTTP→HTTPS redirect${testCaseId(redirectCaseId)} for ${ep.endpointPath}`, async ({
          apiClient,
        }) => {
          const currentBaseUrl = apiClient.papiSalesforcePlatformEvents.getBaseUrl();
          const httpBaseUrl = currentBaseUrl.replace(HTTPS, HTTP);
          apiClient.papiSalesforcePlatformEvents.setBaseUrl(httpBaseUrl);

          const response = await apiClient.papiSalesforcePlatformEvents.postPlatformEventProxy(ep.endpointPath);
          expect(response.status()).toBe(HttpStatusCode.MovedPermanently);
          expect(response.headers()['location']).toContain(HTTPS);
        });
      }
    });
  }
}

test.describe(
  'POST papi-sfplatformevent /wrapper/*', { tag: ['@v3', '@v4', '@security'] }, () => {
    registerPlatformEventSecuritySuite(platformEventSecurityEndpoints);
  }
);
