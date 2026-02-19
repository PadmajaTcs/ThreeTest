/**
 * TEST COVERAGE:
 * Endpoint: POST eapi-bms-proxy-hq /fundcheck
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT169
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios } from '@data/fundcheck/fundcheck-scenarios';
import { makeFundCheckPayload } from '@data/fundcheck/payload';
import { normalizeFundcheck, FundCheckApiResponse } from '@utils/fundcheck-normalizer';

test.describe(
  'POST on /fundcheck', { tag: ['@v3', '@v4', '@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: ['@[123046]'] }, async ({ apiClient }) => {
          const payload = makeFundCheckPayload();
          const response = await apiClient.eapiBmsProxy.postOnFundCheck(payload);
          const apiResponse = (await response.json()) as FundCheckApiResponse;
          expect(response.status()).toBe(HttpStatusCode.OK);
          const normalized = normalizeFundcheck(apiResponse);
          expect(normalized).toMatchSchema('fundcheckResponse');
        }
      );

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.postOnFundCheck(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);