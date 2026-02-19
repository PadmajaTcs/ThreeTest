import { PayeeParameters } from '@interfaces/Payee';
import { BaseScenario } from '@interfaces/Scenarios';
import * as parameters from '@data/payee/payee-parameters';
import { INTERNAL_SERVER_ERROR } from '../constant-messages';
import { HttpStatusCode } from '../statusCodes';

interface PayeeParameterScenarios extends BaseScenario {
  id: string;
  parameters: PayeeParameters;
  errorType?: string;
}

export const invalidParameterScenarios: PayeeParameterScenarios[] = [
  {
    name: 'When no parameters are specified, then returns "INTERNAL_SERVER_ERROR"',
    id: '98924',
    parameters: {},
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "miscellaneousPayeeID" is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98925',
    parameters: parameters.invalidMiscellaneousPayeeIDParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];