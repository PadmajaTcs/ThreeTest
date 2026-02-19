/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /miscpayment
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
import { invalidWIDParameter, notSatisfiedWIDParameter } from '@data/miscpayment/miscpayment-parameters';
import { BAD_REQUEST, ERROR_STATUS_MESSAGE } from '@data/constant-messages';
import { MiscPayment } from '@interfaces/MiscPayment';
import { invalidParameterScenarios } from '@data/miscpayment/miscpayment-parameters-scenarios';

test.describe.skip(
  'GET on /miscpayment', { tag: ['@v3', '@v4','@functional'] }, () => {

    // FIXME: Rewrite test for 'Success' response
    test.fixme(
      'Response should match the expected schema', { tag: [`@[98694]`] }, async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnMiscPayment(notSatisfiedWIDParameter);
        const responseJson: MiscPayment = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson).toMatchSchema('miscPaymentResponse');
      }
    );
    
    test(
      "Response 'status' property should be 'ERROR' if WID is invalid", { tag: [`@[98695]`] }, async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnMiscPayment(invalidWIDParameter);
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.status).toEqual(ERROR_STATUS_MESSAGE);
      }
    );

    test(
      'When no parameters are specified, then it should return 400 error', { tag: [`@[98696]`] }, async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnMiscPayment({} as any);
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.BadRequest);
        expect(responseJson.errorType).toEqual(BAD_REQUEST);
      }
    );

    for (const invalidParameterScenario of invalidParameterScenarios) {
      test(
        `${invalidParameterScenario.name}`, { tag: [`@[${invalidParameterScenario.id}]`] }, async ({ apiClient }) => {
          const response = await apiClient.eapiBmsProxy.getOnMiscPayment(invalidParameterScenario.parameters);
          const responseJson = await response.json();
          expect(response.status()).toEqual(invalidParameterScenario.expectedStatus);
          expect(responseJson.status).toEqual(invalidParameterScenario.status);
        }
      );
    }
  }
);



