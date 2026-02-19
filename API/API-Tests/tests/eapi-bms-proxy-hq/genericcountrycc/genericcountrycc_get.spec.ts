/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /genericcountrycc
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT233 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { GenericCountryCC } from '@interfaces/Genericcountrycc';

test.describe.skip(
  'GET on /genericcountrycc', { tag: ['@v3', '@v4','@functional'] }, () => {
    test(
      'Response should match the expected schema', { tag: [`@[98796]`] }, async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnGenericCountrycc();
        const responseJson: GenericCountryCC = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson).toMatchSchema('GenericCountryCC');
      }
    );

    test(
      'Response should contain the expected number of records', { tag: [`@[98797]`] }, async ({ apiClient }) => {
        const expectedNumberOfCountries = 249;
        const response = await apiClient.eapiBmsProxy.getOnGenericCountrycc();
        const responseJson: GenericCountryCC = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.records).toEqual(expectedNumberOfCountries);
      }
    );
  }
);
