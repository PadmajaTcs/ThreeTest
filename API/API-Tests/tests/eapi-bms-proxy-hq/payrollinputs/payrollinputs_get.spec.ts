/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /payrollinputs
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT370 (AA+: Rework)
 * 
 */
import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { errorParameterScenarios, parameterScenarios } from '@data/payrollinputs/payrollinputs-parameters-scenarios';
import { PayrollInputResponse } from '@interfaces/Payrollinputs';
import { FORMATED_DATES } from '@data/dates';
import { INTERNAL_SERVER_ERROR } from '@data/constant-messages';

test.describe.skip(
  'GET on /payrollinputs', { tag: ['@v3', '@v4', '@functional'] }, () => {
    test.describe('Response Structure Tests', () => {
      test(
        'Response should match the expected schema', { tag: [`@[99106]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs();
          const responseJson: PayrollInputResponse = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson).toMatchSchema('payrollInputsResponse');
        }
      );
  
      test(
        'Response should have defined default pagination', { tag: [`@[99107]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs();
          const responseJson: PayrollInputResponse = await response.json();
          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.records).toEqual(100);
        }
      );

      test(
        'Returns specified PayrollInputIDs when multiple piid parameters are provided', { tag: [`@[99109]`] }, async ({ apiClient }) => {
          const piidParams = ['PAYROLL_INPUT-6-3', 'PAYROLL_INPUT-6-216'];
          const queryParams = { piid: piidParams.toString() };

          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs(queryParams as any);
          const responseJson: PayrollInputResponse = await response.json();

          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.records).toBe(piidParams.length);

          const returnedPiids = responseJson.ResponseData.PayrollInput.map(input => input.PayrollInputID);
          piidParams.forEach(piid => {
            expect(returnedPiids).toContain(piid);
          });
        }
      );
    });
    
    test.describe('Response Parameters Tests', () => {
      for (const parameterScenario of parameterScenarios) {
        test(
          `${parameterScenario.name}`, { tag: [`@[${parameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnPayrollInputs(parameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(parameterScenario.expectedStatus);
            expect(responseJson.records).toBeGreaterThanOrEqual(parameterScenario.expectedLeastLength as number);
          }
        );
      }

      for (const errorParameterScenario of errorParameterScenarios) {
        test(
          `${errorParameterScenario.name}`, { tag: [`@[${errorParameterScenario.id}]`] }, async ({ apiClient }) => {
            const response = await apiClient.eapiBmsProxy.getOnPayrollInputs(errorParameterScenario.parameters);
            const responseJson = await response.json();
            expect(response.status()).toEqual(errorParameterScenario.expectedStatus);
            expect(responseJson.errorType).toEqual(errorParameterScenario.errorType);
          }
        );
      }
    });

    test.describe('Pagination Tests', () => {
      let totalPages: string;
      test.beforeEach(async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnPayrollInputs({
          page: '1',
          asOfEntryDatetime: FORMATED_DATES.todayMatcher,
        });
        const responseJson: PayrollInputResponse = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        totalPages = responseJson.ResponseResults.TotalPages;
      });

      test(
        'Should return expected "Page" and "PageResults" for the first page', { tag: ['@[106845]'] },
        async ({ apiClient, correlationId }) => {
          apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs({
            page: '1',
            asOfEntryDatetime: FORMATED_DATES.todayMatcher,
          });
          const responseJson: PayrollInputResponse = await response.json();

          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.ResponseResults.Page).toEqual('1');
          expect(responseJson.ResponseResults.PageResults).toEqual('100');     
        }
      );

      test(
        'Should return expected "Page" and "PageResults" for the last page', { tag: ['@[106846]'] },
        async ({ apiClient, correlationId }) => {
          apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs({
            page: totalPages,
            asOfEntryDatetime: FORMATED_DATES.todayMatcher,
          });
          const responseJson: PayrollInputResponse = await response.json();

          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.ResponseResults.Page).toEqual(totalPages);
          expect(responseJson.ResponseResults.PageResults).not.toEqual('0');             
        }
      );

      test(
        'Should return expected "Page" and "PageResults" for the after the last page', { tag: ['@[106847]'] },
        async ({ apiClient, correlationId }) => {
          apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
          const afterLastPagePage = (+totalPages + 1).toString();
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs({
            page: afterLastPagePage,
            asOfEntryDatetime: FORMATED_DATES.todayMatcher,
          });
          const responseJson: PayrollInputResponse = await response.json();

          expect(response.status()).toEqual(HttpStatusCode.OK);
          expect(responseJson.ResponseResults.Page).toEqual(afterLastPagePage);
          expect(responseJson.ResponseResults.PageResults).toEqual('0');            
        }
      );

      test(
        'When parameter "page=0", then returns "INTERNAL_SERVER_ERROR"', { tag: ['@[106848]'] },
        async ({ apiClient, correlationId }) => {
          apiClient.eapiBmsProxy.withHeaders({ 'x-correlation-id': correlationId() });
          const response = await apiClient.eapiBmsProxy.getOnPayrollInputs({
            page:'0',
            asOfEntryDatetime: FORMATED_DATES.todayMatcher,
          });

          const responseJson = await response.json();

          expect(response.status()).toEqual(HttpStatusCode.InternalServerError);
          expect(responseJson.errorType).toEqual(INTERNAL_SERVER_ERROR);
        }
      );
    });
  }
);
