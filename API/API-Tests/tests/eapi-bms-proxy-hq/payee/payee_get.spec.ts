/**
 * TEST COVERAGE:
 * Endpoint: GET eapi-bms-proxy-hq /payee
 * Type: Functional
 * 
 * PIPELINE STAGE:
 * - Pipeline: Release
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs: 
 * INT286 (AA+: Rework)
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { HttpStatusCode } from '@data/statusCodes';
import { validMiscellaneousPayeeIDParameter } from '@data/payee/payee-parameters';
import { Payee } from '@interfaces/Payee';
import { SUCCESS_MESSAGE } from '@data/constant-messages';
import { invalidParameterScenarios } from '@data/payee/payee-parameters-scenarios';

test.describe.skip(
  'GET on /payee', { tag: ['@v3', '@v4', '@functional'] }, () => {
    test(
      'Response should match the expected schema', { tag: [`@[98922]`] }, async ({
        apiClient
      }) => {
        const response = await apiClient.eapiBmsProxy.getOnPayee(validMiscellaneousPayeeIDParameter);
        const responseJson: Payee = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson).toMatchSchema('GenericMiscellaneousPayeeDetailsResponse');
      }
    );

    test(
      'Response "status" property should be "Success" if valid "miscellaneousPayeeID" parameter is provided', { tag: [`@[98923]`] }, async ({ apiClient }) => {
        const response = await apiClient.eapiBmsProxy.getOnPayee(validMiscellaneousPayeeIDParameter);
        const responseJson = await response.json();
        expect(response.status()).toEqual(HttpStatusCode.OK);
        expect(responseJson.data.status).toEqual(SUCCESS_MESSAGE);
      }
    );

    for (const invalidParameterScenario of invalidParameterScenarios) {
      test(
        `${invalidParameterScenario.name}`, { tag: [`@[${invalidParameterScenario.id}]`] }, async ({
          apiClient
        }) => {
          const response = await apiClient.eapiBmsProxy.getOnPayee(invalidParameterScenario.parameters);
          expect(response.status()).toEqual(invalidParameterScenario.expectedStatus);
          expect(await response.json()).toHaveProperty('errorType', invalidParameterScenario.errorType);
        }
      );
    }
  }
);