/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /workerdata
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT126c (AA+: Keep)
 * 
 */
import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { parameterScenarios, schemaScenarios } from '@data/workerdata/workerdata-parameter-scenarios';
import { hidenValue, invalidWorkerDataParameter, invalidWorkerTypeParameter, validParameters } from '@data/workerdata/workerdata-parameters';

test.describe.skip(
  'GET on /workerdata', { tag: ['@v3', '@v4', '@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Request with valid parameters should return expected response properties', { tag: [`@[99027]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnWorkerData(validParameters);
          const responseJson = await response.json();
          const responseJsonData = responseJson.data;
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJsonData[0].employeeNumber).toEqual(validParameters.employeeNumber);
          expect(responseJsonData[0].fullName).toEqual(validParameters.fullName);
          expect(responseJsonData[0].lastName).toEqual(validParameters.lastName);
          expect(responseJsonData[0].email).toEqual(hidenValue);
          expect(responseJsonData[0].worker.staffNetworkId).toEqual(validParameters.staffNetworkId);
          expect(responseJsonData[0].worker.procurementAccess).toEqual(validParameters.procurementAccess);
          expect(responseJsonData[0].worker.departmentCode).toEqual(validParameters.departmentCode);
          expect(responseJsonData[0].position.jobProfileCompGrade).toEqual(validParameters.jobProfileCompGrade);
          expect(responseJsonData[0].position.majorOfficeId).toEqual(validParameters.majorOfficeId);
        }
      );

      test(
        'When "WorkerData" parameter is invalid, then returns 400 error', { tag: [`@[99030]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnWorkerData(invalidWorkerDataParameter);
          const responseJson = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.BadRequest);
          expect(responseJson.detail).toEqual("Invalid value 'invalid' for query parameter workerData. invalid is not a valid enum value");
        }
      );

      test(
        'When "WorkerType" parameter is invalid, then returns 400 error', { tag: [`@[113247]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnWorkerData(invalidWorkerTypeParameter);
          const responseJson = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.BadRequest);
          expect(responseJson.detail).toEqual("Invalid value 'invalid' for query parameter workerType. invalid is not a valid enum value");
        }
      );

      test(
        'Response should have defined default pagination', { tag: [`@[99031]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnWorkerData();
          const responseJson = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.page).toEqual(1);
          expect(responseJson.pageSize).toEqual(100);
        }
      );
    });

    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnWorkerData(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.totalRecords).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const schemaScenario of schemaScenarios) {
        test(
          `${schemaScenario.name}`, { tag: [`@[${schemaScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnWorkerData(schemaScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(schemaScenario.expectedStatus);
            // @ts-ignore
            expect(responseJson).toMatchSchema(schemaScenario.expectedSchema);
          }
        );
      }
    });
  }
);
  