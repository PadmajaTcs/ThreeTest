/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /wrapper
 * Type: Security
 * 
 * PIPELINE STAGE:
 * - Pipeline: Build
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * 
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { regularHeaderSet } from '@data/headers';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { getValidBodyHeaders } from '@data/bodyHeaders';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { HTTP, HTTPS } from '@data/protocols';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';

test.describe(
  'GET on /wrapper/*', { tag: ['@v3', '@v4', '@security'] }, () => {
    const scenarioIds = ['110185', '110186', '110187', '110188', '110189', '110190', '110191', '110192', '110193',
      '110194', '110195', '110196', '110197', '110198', '110199', '110200', '110201', '110202', '110203', '110204', 
      '110205', '110206', '110207', '110208', '110209', '110210'];

    const idsForEnv = pickForEnvironment(scenarioIds, ACTIVE_ENVIRONMENT) || [];
    if (!idsForEnv.length) {
      test.describe.skip(`Endpoint: /wrapper/*`, () => { });
      return;
    }
    
    const negativeAuthScenarios = getCompleteHeaderAuthScenarios();

    const mappedScenarios = mapScenarioNamesToIds(idsForEnv, negativeAuthScenarios);
    for (const headerScenario of mappedScenarios) {
      test.describe(`Parameterized scenarios`, () => {
        test.use({ headerScenario });
        test(`${headerScenario.name}${testCaseId(headerScenario.caseId)}`, async ({ apiClient, headersWithUniqueCorrelationId, headerScenario }) => {
          apiClient.papiBmsCore.clearHeaders().withHeaders(headersWithUniqueCorrelationId);
          const response = await apiClient.papiBmsCore.getOnBmscheckProxy(getValidBodyHeaders());
          expect(response.status()).toEqual(headerScenario.expectedStatus);
          expect(await response.json()).toEqual({ error: headerScenario.expectedError });
        });
      });
    }

    test(`When "x-correlation-id" header is missing, then it should return 400 error${testCaseId('110211')}`, async ({
      apiClient
    }) => {
      apiClient.papiBmsCore.clearHeaders().withHeaders(regularHeaderSet.validHeadersWithoutCorrelationId);
      const response = await apiClient.papiBmsCore.getOnBmscheckProxy(getValidBodyHeaders());
      expect(response.status()).toEqual(HttpStatusCode.BadRequest);
      expect(await response.json()).toHaveProperty('errorType', BAD_REQUEST);
      expect(await response.json()).toHaveProperty('detail', MISSING_CORRELATION_ID);
    });

    test(`Should handle HTTP 301 redirect correctly${testCaseId('110212')}`, async ({ apiClient }) => {
      const currentBaseUrl = apiClient.papiBmsCore.getBaseUrl();
      const httpBaseUrl = currentBaseUrl.replace(HTTPS, HTTP);
      apiClient.papiBmsCore.setBaseUrl(httpBaseUrl);

      const response = await apiClient.papiBmsCore.getOnBmscheckProxy(getValidBodyHeaders());
      expect(response.status()).toEqual(HttpStatusCode.MovedPermanently);
      expect(response.headers()['location']).toContain(HTTPS);
    });
  }
);