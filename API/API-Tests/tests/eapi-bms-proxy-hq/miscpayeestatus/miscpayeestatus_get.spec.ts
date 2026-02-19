/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /miscpayeestatus
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT285 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { MiscPayeeStatus } from '@interfaces/MiscPayeeStatus';
import { allValidParameters, validLastUpdatedTimeParameter } from '@data/miscpayeestatus/miscpayeestatus-parameters';
import { isAfter, parseISO } from 'date-fns';
import { errorParameterScenarios, parameterScenarios } from '@data/miscpayeestatus/miscpayeestatus-parameters-scenarios';

test.describe.skip(
  'GET on /miscpayeestatus', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98866]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayeeStatus();
          const responseJson: MiscPayeeStatus = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('miscPayeeStatusResponse');
        }
      );

      test(
        'Request with valid parameters should return expected response properties', { tag: [`@[98867]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayeeStatus(allValidParameters);
          const responseJson: MiscPayeeStatus = await response.json();
          const responseJsonData = responseJson.data!;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].company!.companyReferenceId).toEqual(allValidParameters!.companyReferenceId);
          expect(responseJsonData[0].requestExpressPay).toEqual(Number(allValidParameters!.requestExpressPay));
          expect(responseJsonData[0].requestNumber).toEqual(allValidParameters!.requestNumber);
          expect(responseJsonData[0].externalReference).toEqual(allValidParameters!.externalReference);
          expect(responseJsonData[0].referenceId).toEqual(allValidParameters!.referenceId);
          expect(responseJsonData[0].payee!.miscellaneousPayeeId).toEqual(allValidParameters!.miscellaneousPayeeId);
          expect(responseJsonData[0].documentStatus!.documentStatusId).toEqual(allValidParameters!.documentStatusId);
          expect(responseJsonData[0].paymentStatus!.documentPaymentStatusId).toEqual(allValidParameters!.documentPaymentStatusId);
        }
      );

      test(
        'All lastFunctionallyUpdated properties are not earlier than spefied "lastUpdatedTime" parameter', { tag: [`@[98868]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayeeStatus(validLastUpdatedTimeParameter);
          const expectedDate = parseISO(validLastUpdatedTimeParameter!.lastUpdatedTime as string);
          const responseJson: MiscPayeeStatus = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(record => {
            const lastFunctionallyUpdatedDate = record.miscellaneousPaymentRequestEventGroup!.lastFunctionallyUpdated 
              ? parseISO(record.miscellaneousPaymentRequestEventGroup!.lastFunctionallyUpdated as string)
              : null;
            if (lastFunctionallyUpdatedDate) {
              expect.soft(isAfter(lastFunctionallyUpdatedDate, expectedDate),
                `The "lastFunctionallyUpdated" date '${lastFunctionallyUpdatedDate}' should not be earlier than the specified lastUpdatedTime date '${expectedDate}' parameter`).toBeTruthy();
            } else {
              expect.soft(lastFunctionallyUpdatedDate).toBeNull();
            }
          });
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnMiscPayeeStatus(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            if (responseJson.records) {
              expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
            } else {
              expect(responseJson.records).toBeNull();
            }
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnMiscPayeeStatus(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
