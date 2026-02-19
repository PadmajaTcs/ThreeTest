/**
 * TEST COVERAGE:
 * Endpoint: GET papi-salesforceplatformevents-core-hq /bmscheck
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * 
 * 
 */

import { APIResponse } from '@playwright/test';
import { expect, test } from '@fixtures/apiFixtureV2';
import { getExpectedEnvironment } from '@utils/detect-based-on-env';
import { HttpStatusCode } from '@data/statusCodes';
import { PHASE_3, SUCCESS_MESSAGE } from '@data/constant-messages';
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';

test.describe(
  'GET on /wrapper/bmscheck', { tag: ['@v3', '@v4', '@functional'] }, () => {
    let response: APIResponse;
    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.papiSalesforcePlatformEvents.getOnBmscheckProxy();
    });
  
    test(
      'Response should contain the expected API name for the corresponding phase', { tag: [`@[99242]`] }, async () => {
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.message).toEqual(SUCCESS_MESSAGE);
        expect(responseJson.result.ReadSecuredProperty).toEqual(ServiceResponseEndpoint.papiSalesforcePlatformevent);
        expect(responseJson.result.APIPhase).toMatch(PHASE_3);
      }
    );


    test(
      'Response should return the correct environment based on the API_URL', { tag: [`@[99243]`] }, async () => {
        const expectedEnvironment = getExpectedEnvironment();
        const responseJson = await response.json();
        expect(responseJson.message).toEqual(SUCCESS_MESSAGE);
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.result).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include the correct API name and match secured property',
      { tag: ['@[123595]'] },
      async () => {
        const body = await response.json();
        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.result.APIName).toEqual(ServiceResponseEndpoint.papiSalesforcePlatformevent);
        expect(body.result.APIName).toBe(body.result.ReadSecuredProperty);
      }
    );
  }
);
