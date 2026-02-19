/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /dutystation
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT175 (Replaced by 367)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { isAfter, parseISO } from 'date-fns';
import { HttpStatusCode } from '@data/statusCodes';
import { DutyStation } from '@interfaces/DutyStation';
import { validLastFunctionallyUpdatedParameter } from '@data/dutystation/dutystations-parameters';
import { errorParameterScenarios, parameterScenarios } from '@data/dutystation/dutystation-parameters-scenarios';

test.describe.skip(
  'GET on /dutystation', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {

      test(
        'Response should match the expected schema', { tag: [`@[98728]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnDutyStation();
          const responseJson: DutyStation = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('dutystation');
        }
      );

      test(
        'All lastFunctionallyUpdated properties are not earlier than spefied "lastFunctionallyUpdated" parameter', { tag: [`@[98729]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnDutyStation(validLastFunctionallyUpdatedParameter);
          const expectedDate = parseISO(validLastFunctionallyUpdatedParameter!.lastFunctionallyUpdated as string);
          const responseJson: DutyStation = await response.json();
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
            const response = await apiClient.eapiBmsProxy.getOnDutyStation(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnDutyStation(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
