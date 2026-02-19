/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /UNexchangerates
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT90
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { UnexchangeRates, UnexchangeRatesParameters } from '@interfaces/UnexchangeRates';
import { HttpStatusCode } from '@data/statusCodes';
import { validGsmParameters } from '@data/UNexchangerates/UNexchangerates-parameters';
import * as scenarios from '@data/UNexchangerates/UNexchangerates-parameters-scenarios';

test.describe.skip(
  'GET on /UNexchangerates',
  {
    tag: ['@v3', '@v4', '@functional'],
  },
  () => {
    test(
      'Response should match the expected schema',
      { tag: [`@[98984]`] },
      async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnUnexchangeRates(validGsmParameters as UnexchangeRatesParameters,);
        const responseJson: UnexchangeRates = await response.json();

        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson).toMatchSchema('unexchangerates');
      },
    );

    test(
      'Response should contain the expected filtered record (gsm USD->EUR)',
      { tag: [`@[98985]`] },
      async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnUnexchangeRates(validGsmParameters as UnexchangeRatesParameters,);
        const responseJson: UnexchangeRates = await response.json();
        const responseJsonData = responseJson.data ?? [];

        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJsonData.length).toBeGreaterThan(0);

        const firstRecord = responseJsonData[0];

        expect(firstRecord.fromCurrency).toEqual('USD');
        expect(firstRecord.toCurrency).toEqual('EUR');
        expect(/^[0-9]+\.?[0-9]*$/.test(String(firstRecord.conversionRate))).toBe(true);
        expect(typeof firstRecord.conversionType).toBe('string');
        expect(/\d{4}-\d{2}-\d{2}/.test(firstRecord.effectiveTimestamp!)).toBe(true);
      },
    );

    test(
      'Response should contain a three-letter UN currency code',
      { tag: [`@[98994]`] },
      async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnUnexchangeRates(validGsmParameters as UnexchangeRatesParameters,);
        const responseJson: UnexchangeRates = await response.json();
        const responseJsonData = responseJson.data ?? [];

        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJsonData.length).toBeGreaterThan(0);

        const firstRecord = responseJsonData[0];

        expect(/^[A-Z]{3}$/.test(firstRecord.unCurrencyCode!)).toBe(true);
      },
    );

    for (const gsmScenario of scenarios.gsmValidationScenarios) {
      test(
        `${gsmScenario.name}`,
        { tag: [`@[${gsmScenario.id}]`] },
        async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnUnexchangeRates(gsmScenario.parameters as UnexchangeRatesParameters,);
          const responseJson: UnexchangeRates = await response.json();
          const responseJsonData = responseJson.data ?? [];

          expect(response.status()).toEqual(gsmScenario.expectedStatus);
          expect(responseJsonData.length).toBeGreaterThanOrEqual(gsmScenario.expectedLeastLength as number,);
          expect(responseJsonData.length).toBeGreaterThan(0);

          const firstRecord = responseJsonData[0];

          expect(firstRecord.fromCurrency).toContain(gsmScenario.expectedFromCurrency as string,);
          expect(firstRecord.toCurrency).toContain(gsmScenario.expectedToCurrency as string,);
          expect(firstRecord.conversionType).toContain(gsmScenario.expectedCurrencyRateType as string,);
          expect(firstRecord.conversionDate).toEqual(firstRecord.effectiveTimestamp);
          expect(/^[0-9]+\.?[0-9]*$/.test(String(firstRecord.invConversionRate))).toBe(true);
          expect(/^[A-Z]{3}$/.test(firstRecord.unCurrencyCode!)).toBe(true);
        },
      );
    }

    for (const invalidScenario of scenarios.invalidParameterScenariosGsm) {
      test(
        `${invalidScenario.name}`,
        { tag: [`@[${invalidScenario.id}]`] },
        async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnUnexchangeRates(invalidScenario.parameters as UnexchangeRatesParameters,);
          const body = await response.json();

          expect(response.status()).toEqual(invalidScenario.expectedStatus);
          expect(body).toHaveProperty('errorType', invalidScenario.errorType);
        },
      );
    }
  },
);
