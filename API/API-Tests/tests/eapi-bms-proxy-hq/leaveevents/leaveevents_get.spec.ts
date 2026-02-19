/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /leaveevents
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT38 (AA+: Pending decision)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { isBefore } from 'date-fns';
import { HttpStatusCode } from '@data/statusCodes';
import { validOgranizationAndStartDateWithEndDateParameters } from '@data/leaveevents/leaveevents-parameters';
import { LeaveEvents } from '@interfaces/LeaveEvents';
import { errorParameterScenarios, parameterScenarios } from '@data/leaveevents/leaveevents-parameters-scenarios';
import { convertToISODate } from '@utils/date-converter';

test.describe.skip(
  'GET on /leaveevents', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[94985]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnLeaveEvents(validOgranizationAndStartDateWithEndDateParameters);
          const responseJson: LeaveEvents = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('leaveeventsresponse');
        }
      );

      test(
        'All actualLeaveEndDates are not later than spefied "endDate" parameter', { tag: [`@[94992]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnLeaveEvents(validOgranizationAndStartDateWithEndDateParameters);
          const endDate = convertToISODate(validOgranizationAndStartDateWithEndDateParameters.endDate as string);
          const responseJson: LeaveEvents = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(identity => {
            const leaveEndDate = convertToISODate(identity.leave!.actualLeaveEndDate as string);
            expect.soft(isBefore(leaveEndDate!, endDate as Date),
              `The leave end date '${leaveEndDate}' should not be later than the specified end date '${endDate}'`)
              .toBeTruthy();
            
          });
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnLeaveEvents(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnLeaveEvents(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
