/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /travelrequests
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT350 (AA+: Pending decision)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios, parameterScenarios, sortingScenarios } from '@data/travelrequests/travelrequests-parameters-scenarios';
import { TravelRequests } from '@interfaces/TravelRequests';
import { isAfter, isBefore, parseISO } from 'date-fns';
import { validModifiedAfterDateParametersSet, validModifiedBeforeDateParametersSet } from '@data/travelrequests/travelrequests-parameters';
import { OrderBy, SortByField, checkSorting } from '@data/travelrequests/travelrequests-sorting';

// FIXME: Decommissioned
test.describe.fixme(
  'GET on /travelrequests', { tag: ['@v3', '@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98652]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnTravelRequests();
          const responseJson: TravelRequests = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('travelRequestsResponse');
        }
      );

      test(
        'Response should have defined default pagination', { tag: [`@[98653]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnTravelRequests();
          const responseJson: TravelRequests = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.records).toEqual(10);
        }
      );

      test(
        'All creationDates are not later than spefied "modifiedBefore" parameter', { tag: [`@[98654]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnTravelRequests(validModifiedBeforeDateParametersSet);
          const expectedDate = parseISO(validModifiedBeforeDateParametersSet.modifiedBefore as string);
          const responseJson: TravelRequests = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(record => {
            const creationDate = parseISO(record.creationDate as string);
            expect.soft(isBefore(creationDate, expectedDate as Date),
              `The "creationDate" date '${creationDate}' should not be later than the specified modifiedBefore date '${expectedDate}' parameter`)
              .toBeTruthy();
          });
        }
      );

      test(
        'All creationDates are not earlier than spefied "modifiedAfter" parameter', { tag: [`@[98655]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnTravelRequests(validModifiedAfterDateParametersSet);
          const expectedDate = parseISO(validModifiedAfterDateParametersSet.modifiedAfter as string);
          const responseJson: TravelRequests = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(record => {
            const creationDate = parseISO(record.creationDate as string);
            expect.soft(isAfter(creationDate, expectedDate as Date),
              `The "creationDate" date '${creationDate}' should not be earlier than the specified modifiedAfter date '${expectedDate}' parameter`)
              .toBeTruthy();
          });
        }
      );

      for (const sortingScenario of sortingScenarios) {
        test(
          `${sortingScenario.name}`, { tag: [`@[${sortingScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnTravelRequests(sortingScenario.parameters);
            const responseJson: TravelRequests = await response.json();
            expect(response.status()).toEqual(sortingScenario.expectedStatus);
            expect(checkSorting(
              responseJson.data!, sortingScenario.sortBy as SortByField, sortingScenario.orderBy as OrderBy
            )).toBeTruthy();
          }
        );
      }
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnTravelRequests(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }
      
      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnTravelRequests(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
