/**
 * TEST COVERAGE:
 * Endpoint: GET /wrapper/bmscheck (sapi-sap via wrapper)
 * Type: Functional
 *
 * PIPELINE STAGE:
 * - Pipeline: Release
 *
 * ENVIRONMENTS:
 * - DEV
 */

import { APIResponse } from '@playwright/test';
import { expect, test } from '@fixtures/apiFixtureV2';
import { getExpectedEnvironment, getExpectedPhase } from '@utils/detect-based-on-env';
import { HttpStatusCode } from '@data/statusCodes';
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';
import { SUCCESS_MESSAGE } from '@data/constant-messages';

test.describe(
  'GET on /wrapper/bmscheck',
  { tag: ['@v3', '@v4', '@functional'] },
  () => {
    let response: APIResponse;

    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.sapiSapCore.getOnBmscheckProxy();
    });

    test(
      'Response should contain expected API name for corresponding phase',
      { tag: ['@[126121]'] },
      async () => {
        const body = await response.json();
        const expectedPhase = getExpectedPhase();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);

        expect(body.result.APIName).toBe(ServiceResponseEndpoint.sapiSap);
        expect(body.result.ReadSecuredProperty).toBe('sapi-sap-core');

        expect(body.result.APIPhase).toMatch(expectedPhase);
      }
    );

    test(
      'Response should return the correct environment based on the API_URL',
      { tag: ['@[126122]'] },
      async () => {
        const expectedEnvironment = getExpectedEnvironment();
        const body = await response.json();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);
        expect(body.result).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include correct API name',
      { tag: ['@[126123]'] },
      async () => {
        const body = await response.json();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);

        expect(body.result.APIName).toBe(ServiceResponseEndpoint.sapiSap);
      }
    );
  }
);
