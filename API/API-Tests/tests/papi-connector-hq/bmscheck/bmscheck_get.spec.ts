/**
 * TEST COVERAGE:
 * Endpoint: GET /wrapper/bmscheck (papi-connector via wrapper)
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
import { getExpectedEnvironment } from '@utils/detect-based-on-env';
import { HttpStatusCode } from '@data/statusCodes';
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';
import { PHASE_3, SUCCESS_MESSAGE } from '@data/constant-messages';

test.describe(
  'GET on /wrapper/bmscheck',
  { tag: ['@v3', '@v4', '@functional'] },
  () => {
    let response: APIResponse;

    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.papiConnector.getOnBmscheckProxy();
    });

    test(
      'Response should contain the expected API name for the corresponding phase',
      { tag: ['@[125118]'] },
      async () => {
        const body = await response.json();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);

        expect(body.result.APIName).toBe(ServiceResponseEndpoint.papiConnector);
        expect(body.result.ReadSecuredProperty).toBe('papi-connectors-core');

        expect(body.result.APIPhase).toMatch(PHASE_3);
      }
    );

    test(
      'Response should return the correct environment based on the API_URL',
      { tag: ['@[126119]'] },
      async () => {
        const expectedEnvironment = getExpectedEnvironment();
        const body = await response.json();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);
        expect(body.result).toHaveProperty('Env', expectedEnvironment);
      }
    );

    test(
      'Response should include correct secured property and API name should be secured property + "-hq"',
      { tag: ['@[126120]'] },
      async () => {
        const body = await response.json();

        expect(response.status()).toBe(HttpStatusCode.OK);
        expect(body.message).toBe(SUCCESS_MESSAGE);

        expect(body.result.ReadSecuredProperty).toBe('papi-connectors-core');
        expect(body.result.APIName).toBe(`${body.result.ReadSecuredProperty}-hq`);
      }
    );
  }
);
