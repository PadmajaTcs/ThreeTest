/**
 * TEST COVERAGE:
 * Endpoint: GET papi-bms-core-hq /bmscheck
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
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';
import { getExpectedEnvironment, getExpectedPhase } from '@utils/detect-based-on-env';
import { HttpStatusCode } from '@data/statusCodes';
import { SUCCESS_MESSAGE } from '@data/constant-messages';


test.describe(
  'GET on /wrapper/bmscheck', { tag: ['@v3', '@v4', '@functional'] }, () => {
    let response: APIResponse;
    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.papiBmsCore.getOnBmscheckProxy();
    });

    test(
      'Response should contain the expected API name for the corresponding phase', { tag: [`@[99227]`] }, async () => {
        const responseJson = await response.json();
        const expectedPhase = getExpectedPhase();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.message).toEqual(SUCCESS_MESSAGE);
        expect(responseJson.result.ReadSecuredProperty).toEqual(ServiceResponseEndpoint.papiBmsCore);
        expect(responseJson.result.APIPhase).toMatch(expectedPhase);
      }
    );

    test(
      'Response should return the correct environment based on the API_URL', { tag: [`@[99228]`] }, async () => {
        const expectedEnvironment = getExpectedEnvironment();
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.message).toEqual(SUCCESS_MESSAGE);
        expect(responseJson.result).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include the correct API name and match secured property',
      { tag: ['@[123566]'] },
      async () => {
        const body = await response.json();
        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.result.APIName).toEqual(ServiceResponseEndpoint.papiBmsCore);
        expect(body.result.APIName).toBe(body.result.ReadSecuredProperty);
      }
    );
  }
);