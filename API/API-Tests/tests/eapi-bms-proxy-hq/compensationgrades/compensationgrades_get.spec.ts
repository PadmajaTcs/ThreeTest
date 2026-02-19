/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /compensationgrades
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT231 (AA+: Keep)
 * 
 */

import { APIResponse } from '@playwright/test';
import { expect, test } from '@fixtures/apiFixtureV2';
import { CompensationGrades } from '@interfaces/CompensationGrades';
import { HttpStatusCode } from '@data/statusCodes';
import { MINIMUM_EXPECTED_RECORDS } from '@data/constant-messages';

test.describe.skip(
  'GET on /compensationgrades', { tag: ['@v3', '@v4','@functional'] }, () => {
    let response: APIResponse;
    test.beforeEach(async ({ apiClient }) => {
      response = await apiClient.eapiBmsProxy.getOnCompensationgrades();
    });

    test(
      'Response should match the expected schema', { tag: [`@[94174]`] }, async () => {
        const responseJson: CompensationGrades = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson).toMatchSchema('CompensationGrades');
      }
    );

    test(
      'Response should contain at least 10 records', { tag: [`@[94771]`] }, async () => {
        const responseJson: CompensationGrades = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.records).toBeGreaterThan(MINIMUM_EXPECTED_RECORDS);
      }
    );
  }
);
