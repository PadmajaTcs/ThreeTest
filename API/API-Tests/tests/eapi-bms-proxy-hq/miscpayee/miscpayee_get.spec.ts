/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /miscpayee
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT287 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { isAfter, parseISO } from 'date-fns';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios, parameterScenarios } from '@data/miscpayee/miscpayee-parameters-scenarios';
import { MiscPayee } from '@interfaces/MiscPayee';
import { allValidParameters, validLastFunctionallyUpdatedParameter } from '@data/miscpayee/miscpayee-parameters';

// FIXME: Decommissioned
test.describe.fixme(
  'GET on /miscpayee', { 
    tag: ['@v3', '@v4','@functional'], 
    annotation: {
      type: 'issue',
      description: 'https://dev.azure.com/WHOHQ/BMSDEVOPS/_workitems/edit/108226',
    }, 
  }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98456]`] } ,async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayee();
          const responseJson: MiscPayee = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('miscPayeeResponse');
        }
      );

      test(
        'Request with valid parameters should return expected response properties', { tag: [`@[98457]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayee(allValidParameters);
          const responseJson: MiscPayee = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].miscellaneousPayeeId).toEqual(allValidParameters!.miscellaneousPayeeID);
          expect(responseJsonData[0].miscellaneousPayeeCategoryId).toEqual(allValidParameters!.miscellaneousPayeeCategoryID);
          expect(responseJsonData[0]['iso3166-1Alpha3Code']).toEqual(allValidParameters!.countryCode);
        }
      );

      test(
        'All lastFunctionallyUpdated properties are not earlier than spefied "lastFunctionallyUpdated" parameter', { tag: [`@[98458]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayee(validLastFunctionallyUpdatedParameter);
          const expectedDate = parseISO(validLastFunctionallyUpdatedParameter!.lastFunctionallyUpdated as string);
          const responseJson: MiscPayee = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(record => {
            const lastFunctionallyUpdatedDate = parseISO(record.lastFunctionallyUpdated as string);
            expect.soft(isAfter(lastFunctionallyUpdatedDate, expectedDate as Date),
              `The "lastFunctionallyUpdated" date '${lastFunctionallyUpdatedDate}' should not be earlier than the specified lastFunctionallyUpdated date '${expectedDate}' parameter`)
              .toBeTruthy();
          });
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnMiscPayee(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnMiscPayee(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
