/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /orghierarchy
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT336 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios, parameterScenarios } from '@data/orghierarchy/orghierarchy-parameters-scenarios';
import { OrgHierarchy } from '@interfaces/OrgHierarchy';

test.describe.skip(
  'GET on /orghierarchy', { tag: ['@v3', '@v4','@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[98501]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnOrgHierarchy();
          const responseJson: OrgHierarchy = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('orgHierarchyResponse');
        }
      );
  
      test(
        'Response should have defined default pagination', { tag: [`@[98502]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnOrgHierarchy();
          const responseJson: OrgHierarchy = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.records).toEqual(100);
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnOrgHierarchy(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
            expect(responseJson.data[0].orgTypeId).toEqual(parameterScenario.expectedOrgTypeId);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnOrgHierarchy(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });
  }
);
