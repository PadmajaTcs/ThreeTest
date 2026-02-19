/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /genericsupplier
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT140 (AA+: Cancelled)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { validCountryIdParameter, validParameters } from '@data/genericsupplier/genericsupplier-parameters';
import { errorParameterScenarios, parameterScenarios } from '@data/genericsupplier/genericsupplier-parameters-scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { GenericSupplier } from '@interfaces/GenericSupplier';

// FIXME: Decommissioned
test.describe.fixme(
  'GET on /genericsupplier', { 
    tag: ['@v3', '@v4','@functional'],
    annotation: {
      type: 'issue',
      description: 'https://dev.azure.com/WHOHQ/BMSDEVOPS/_workitems/edit/105614',
    }, 
  }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98825]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericSupplier(validCountryIdParameter);
          const responseJson: GenericSupplier = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('genericSupplierResponse');
        }
      );

      test(
        'Request with valid parameters should return expected response properties', { tag: [`@[98826]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnGenericSupplier(validParameters);
          const responseJson: GenericSupplier = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].supplier!.supplierGroupId).toEqual(validParameters.supplierGroupId);
          expect(responseJsonData[0].address.allAddressesGroup![0].countryAlpha3Code).toEqual(validParameters.countryId);
          expect(responseJsonData[0].supplier!.supplierCategoryId).toEqual(validParameters.supplierCategoryId);
          expect(responseJsonData[0].supplier!.supplierId).toEqual(validParameters.supplierId);
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericSupplier(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnGenericSupplier(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);