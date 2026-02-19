import { PaymentTypesParameters } from '@interfaces/PaymentTypes';
import { BaseScenario } from '@interfaces/Scenarios';
import * as parameters from '@data/paymenttypes/paymenttypes-parameters';
import { HTTP_BAD_REQUEST, INVALID_DATE_FORMAT } from '../constant-messages';
import { HttpStatusCode } from '../statusCodes';

interface PaymentTypesParameterScenarios extends BaseScenario {
  id: string;
  parameters: PaymentTypesParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: PaymentTypesParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when all valid parameters are specified',
    id: '98952',
    parameters: parameters.allValidParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: PaymentTypesParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "HTTP_BAD_REQUEST"',
    id: '98953',
    parameters: {},
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: HTTP_BAD_REQUEST,
  },
  {
    name: 'When "currentDate" parameter is missing, then returns "HTTP_BAD_REQUEST"',
    id: '98954',
    parameters: parameters.validLastRunDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: HTTP_BAD_REQUEST,
  },
  {
    name: 'When "lastRunDate" parameter is missing, then returns "HTTP_BAD_REQUEST"',
    id: '98955',
    parameters: parameters.validCurrentDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: HTTP_BAD_REQUEST,
  },
  {
    name: 'When "currentDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98956',
    parameters: parameters.invalidCurrentDateAndValidLastRunDateParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "lastRunDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98957',
    parameters: parameters.invalidLastRunDateAndValidCurrentDateParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
];