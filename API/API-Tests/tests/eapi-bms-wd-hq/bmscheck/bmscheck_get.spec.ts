/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-wd-hq /bmscheck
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
import { getExpectedPhase, getExpectedEnvironment } from '@utils/detect-based-on-env';
import { HttpStatusCode } from '@data/statusCodes';
import { ServiceResponseEndpoint} from '@data/serviceEndpoint';

test.describe(
  'GET on /bmscheck', { tag: ['@v3', '@v4', '@functional'] }, () => {
    let response: APIResponse;
    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.eapiBmsWd.getOnBmscheck();
    });
      
    test(
      'Response should contain the expected API name for the corresponding phase', { tag: [`@[99197]`] }, async () => {
        const responseJson = await response.json();
        const expectedPhase = getExpectedPhase(responseJson.APIName);
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.ReadSecuredProperty).toEqual(ServiceResponseEndpoint.eapiBmsWd);
        expect(responseJson.APIPhase).toMatch(expectedPhase);
      }
    );

    test(
      'Response should return the correct environment based on the API_URL', { tag: [`@[99198]`] }, async () => {
        const expectedEnvironment = getExpectedEnvironment();

        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(await response.json()).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include the correct API name and match secured property',
      { tag: ['@[123565]'] },
      async () => {
        const body = await response.json();
        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.APIName).toEqual(ServiceResponseEndpoint.eapiBmsWd);
        expect(body.APIName).toBe(body.ReadSecuredProperty);
      }
    );
  }
);
