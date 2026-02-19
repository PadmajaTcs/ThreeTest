import { MiscPaymentParameters } from '@interfaces/MiscPayment';
import { BaseScenario } from '@interfaces/Scenarios';
import * as parameters from '@data/miscpayment/miscpayment-parameters';
import { ERROR_STATUS_MESSAGE } from '../constant-messages';
import { HttpStatusCode } from '../statusCodes';

interface MiscPaymentParameterScenarios extends BaseScenario {
  id: string;
  parameters: MiscPaymentParameters;
  status?: string;
}

export const invalidParameterScenarios: MiscPaymentParameterScenarios[] = [
  {
    name: 'Response "status" property should be "ERROR" if WID is not satisfied',
    id: '98697',
    parameters: parameters.notSatisfiedWIDParameter,
    expectedStatus: HttpStatusCode.OK,
    status: ERROR_STATUS_MESSAGE,
  },
  {
    name: 'Response "status" property should be "ERROR" if WID has incorrect format',
    id: '98698',
    parameters: parameters.incorrectlyFormattedWIDParameter,
    expectedStatus: HttpStatusCode.OK,
    status: ERROR_STATUS_MESSAGE,
  },
];