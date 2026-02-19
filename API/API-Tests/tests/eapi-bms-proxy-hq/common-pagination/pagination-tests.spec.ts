/**
 * TEST COVERAGE:
 * Endpoints - GET eapi-bms-proxy-hq:
 * 
 * /costcenterandfunds
 * /dutystation
 * /genericpositions
 * /genericworktag
 * /leaveevents
 * /locations
 * /organization
 * /workerdata
 * 
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT328
 * INT175
 * INT129
 * INT107
 * INT38
 * INT108
 * INT365
 * INT126c
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import { QueryParams } from '@interfaces/QueryParams';
import { filledStaffingStatusParameter } from '@data/genericpositions/genericpositions-parameters';
import { spendCategoryWorktagTypeIdParameter } from '@data/genericworktag/genericworktag-parameters';
import { validOgranizationAndStartDateWithEndDateParameters } from '@data/leaveevents/leaveevents-parameters';
import { businessSiteLocationParameter } from '@data/locations/locations-parameters';
import { validFullSourceParametersSet } from '@data/organization/organization-parameters';
import { workerDetailsWorkerTypeParameter } from '@data/workerdata/workerdata-parameters';
import { pageAndPageSizeParameter } from '@data/parameters';

const endpoints = [
  {
    endpointPath: '/costcenterandfunds',
    scenarioIds: ['111321', '111322', '111323', '111324'],
    queryParams: pageAndPageSizeParameter
  },
  // {
  //   endpointPath: '/dutystation',
  //   scenarioIds: ['111389', '111390', '111391', '111393'],
  //   queryParams: validLastFunctionallyUpdatedParameter
  // },
  {
    endpointPath: '/genericpositions',
    scenarioIds: ['111425', '111426', '111427', '111428'],
    queryParams: filledStaffingStatusParameter
  },
  {
    endpointPath: '/genericworktag',
    scenarioIds: ['111283', '111284', '111285', '111286'],
    queryParams: spendCategoryWorktagTypeIdParameter
  },
  {
    endpointPath: '/leaveevents',
    scenarioIds: ['111263', '111264', '111265', '111266'],
    queryParams: validOgranizationAndStartDateWithEndDateParameters
  },
  {
    endpointPath: '/locations',
    scenarioIds: ['111353', '111354', '111355', '111356'],
    queryParams: businessSiteLocationParameter
  },
  {
    endpointPath: '/organization',
    scenarioIds: ['111328', '111329', '111330', '111331'],
    queryParams: validFullSourceParametersSet
  },
  {
    endpointPath: '/workerdata',
    scenarioIds: ['111100', '111101', '111102', '111103'],
    queryParams: workerDetailsWorkerTypeParameter
  },
  {
    endpointPath: '/perdiemrates',
    scenarioIds: ['112990', '112991', '112992', '112993'],
    queryParams: pageAndPageSizeParameter
  },
];

test.describe.skip('Pagination Tests', () => {
  for (const ep of endpoints) {
    test.describe(
      `Endpoint: ${ep.endpointPath}`, { tag: ['@v3', '@v4','@functional'] }, () => {
        let totalPages: number;
        let asOf: string;
        test.beforeEach(async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, ep.queryParams as QueryParams);
          const responseJson = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          totalPages = responseJson.totalPages;
          asOf = responseJson.asOf;
        });

        test(
          'Should return expected "page" and "pageSize" for the first page', { tag: [`@[${ep.scenarioIds[0]}]`] },
          async ({ apiClient, correlationId }) => {
            apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, {
              ...ep.queryParams,
              asOf: asOf,
            });
            const responseJson = await response.json();

            expect(response.status()).toEqual(HttpStatusCode.OK);
            expect(responseJson.page).toEqual(1);
            expect(responseJson.pageSize).toEqual(100);
          }
        );

        test(
          'Should return expected "page" and "pageSize" for the last page', { tag: [`@[${ep.scenarioIds[1]}]`] },
          async ({ apiClient, correlationId }) => {
            apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, {
              ...ep.queryParams,
              page: totalPages,
              asOf: asOf,
            });
            const responseJson = await response.json();

            expect(response.status()).toEqual(HttpStatusCode.OK);
            expect(responseJson.page).toEqual(totalPages);
            expect(responseJson.pageSize).not.toEqual(0);
          }
        );

        test(
          'Should return expected "page" and "pageSize" for the after the last page', { tag: [`@[${ep.scenarioIds[2]}]`] },
          async ({ apiClient, correlationId }) => {
            apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
            const afterLastPagePage = (+totalPages + 1);
            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, {
              ...ep.queryParams,
              page: afterLastPagePage,
              asOf: asOf,
            });
            const responseJson = await response.json();

            expect(response.status()).toEqual(HttpStatusCode.OK);
            expect(responseJson.page).toEqual(afterLastPagePage);
            expect(responseJson.pageSize).toEqual(0);
          }
        );

        test(
          'When parameter "page=0", then returns "INTERNAL_SERVER_ERROR"', { tag: [`@[${ep.scenarioIds[3]}]`] },
          async ({ apiClient, correlationId }) => {
            apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, {
              ...ep.queryParams,
              page: 0,
            });

            const responseJson = await response.json();
            expect(response.status()).toEqual(HttpStatusCode.InternalServerError);
            expect(responseJson.errorType).toEqual(INTERNAL_SERVER_ERROR);
          }
        );
      }
    );
  }
});
