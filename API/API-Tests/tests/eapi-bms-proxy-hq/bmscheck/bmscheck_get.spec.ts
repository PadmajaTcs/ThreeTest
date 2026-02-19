/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /bmscheck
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
import { PHASE_3_1 } from '@data/constant-messages';
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';

test.describe(
  'GET on /bmscheck', { tag: ['@v3', '@v4','@functional'] }, () => {
    let response: APIResponse;
    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.eapiBmsProxy.getOnBmscheck();
    });

    test(
      'Response should contain the expected API name for the corresponding phase', { tag: [`@[99101]`] }, async () => {
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.ReadSecuredProperty).toEqual(ServiceResponseEndpoint.eapiBmsProxy);
        expect(responseJson.APIPhase).toMatch(PHASE_3_1);
      }
    );

    test(
      'Response should return the correct environment based on the API_URL', { tag: [`@[99102]`] }, async () => {
        const expectedEnvironment = getExpectedEnvironment();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(await response.json()).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include the correct API name and match secured property',
      { tag: ['@[123564]'] },
      async () => {
        const body = await response.json();
        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.APIName).toEqual(ServiceResponseEndpoint.eapiBmsProxy);
        expect(body.APIName).toBe(body.ReadSecuredProperty);
      }
    );
  }
);