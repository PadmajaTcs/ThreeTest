/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /organization
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT365 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { validLastFunctionallyUpdatedParameter, validParameters } from '@data/organization/organization-parameters';
import { errorParameterScenarios, parameterScenarios } from '@data/organization/organization-parameters-scenarios';
import { Organizations } from '@interfaces/Organization';
import { isAfter, parseISO } from 'date-fns';

test.describe.skip(
  'GET on /organization', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[100684]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnOrganization();
          const responseJson: Organizations = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('organizationDailyResponse');
        }
      );
        
      test(
        'All lastFunctionallyUpdated properties are not earlier than spefied "lastFunctionallyUpdated" parameter', { tag: [`@[111674]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnOrganization(validLastFunctionallyUpdatedParameter);
          const expectedDate = parseISO(validLastFunctionallyUpdatedParameter!.lastFunctionallyUpdated as string);
          const responseJson: Organizations = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          responseJson.data!.forEach(record => {
            const lastFunctionallyUpdatedDate = parseISO(record.lastFunctionallyUpdated as string);
            expect.soft(isAfter(lastFunctionallyUpdatedDate, expectedDate as Date),
              `The "lastFunctionallyUpdated" date '${lastFunctionallyUpdatedDate}' should not be earlier than the specified lastFunctionallyUpdated date '${expectedDate}' parameter`)
              .toBeTruthy();
          });
        }
      );

      test(
        'Request with valid parameters should return expected response properties', { tag: [`@[100685]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnOrganization(validParameters);
          const responseJson: Organizations = await response.json();
          const responseJsonData = responseJson.data;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData![0].region).toEqual(validParameters?.region);
          expect(responseJsonData![0].orgPath).toEqual(validParameters?.orgPath);
          expect(responseJsonData![0].staffingModel).toEqual(validParameters?.staffModel);
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnOrganization(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnOrganization(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);