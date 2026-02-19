/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-wd-hq /bmscheck
 * Type: Security
 * 
 * PIPELINE STAGE:
 * - Pipeline: Build
 * 
 * ENVIRONMENTS:
 * - DEV
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { regularHeaderSet } from '@data/headers';
import { getSimpleHeaderScenariosOld } from '@data/negative-auth-scenarios';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { HTTP, HTTPS } from '@data/protocols';

test.describe(
  'GET on /bmscheck', { tag: ['@v3', '@v4', '@security'] }, () => {
    const scenarioIds = [
      '99201','99202','99203','99204','99205','99206','99207','99208','99209',
    ];
    const mappedScenarios = mapScenarioNamesToIds(scenarioIds, getSimpleHeaderScenariosOld());
    for (const headerScenario of mappedScenarios) {
      test.describe('Parameterized scenarios', () => {
        test.use({ headerScenario });
        test(
          `${headerScenario.name}`, { tag: [`@[${headerScenario.caseId}]`] }, async ({ apiClient, headersWithUniqueCorrelationId, headerScenario }) => {
            apiClient.eapiBmsWd.clearHeaders().withHeaders(headersWithUniqueCorrelationId);
            const response = await apiClient.eapiBmsWd.getOnBmscheck();
            expect(response.status()).toEqual(headerScenario.expectedStatus);
            expect(await response.json()).toEqual({ error: headerScenario.expectedError });
          }
        );
      });
    }

    test(
      'When "x-correlation-id" header is missing, then it should return 400 error', { tag: [`@[99210]`] }, async ({
        apiClient,
      }) => {
        apiClient.eapiBmsWd.clearHeaders().withHeaders(regularHeaderSet.validClientIdAndClientSecretHeaders);
        const response = await apiClient.eapiBmsWd.getOnBmscheck();
        expect(response.status()).toEqual(HttpStatusCode.BadRequest);
        const body = await response.json();
        expect(body).toHaveProperty('errorType', BAD_REQUEST);
        expect(body).toHaveProperty('detail', MISSING_CORRELATION_ID);
      }
    );

    test(
      'Should handle HTTP 301 redirect correctly', { tag: [`@[106662]`] }, async ({ apiClient }) => {
        const currentBaseUrl = apiClient.eapiBmsWd.getBaseUrl();
        const httpBaseUrl = currentBaseUrl.replace(HTTPS, HTTP);
        apiClient.eapiBmsWd.setBaseUrl(httpBaseUrl);

        const response = await apiClient.eapiBmsWd.getOnBmscheck();
        expect(response.status()).toEqual(HttpStatusCode.MovedPermanently);
        expect(response.headers()['location']).toContain(HTTPS);
      }
    );
  }
);
