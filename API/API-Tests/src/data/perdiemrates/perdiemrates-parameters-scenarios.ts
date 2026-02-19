import { BaseScenario } from '@interfaces/Scenarios';
import * as parameters from '@data/perdiemrates/perdiemrates-parameters';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '../constant-messages';
import { PerdiemratesParameters } from '@interfaces/Perdiemrates';
import { pageAndPageSizeParameter } from '@data/parameters';

interface PerdiemratesParameterScenarios extends BaseScenario {
  id: string;
  parameters: PerdiemratesParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: PerdiemratesParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when only pagination parameters are specified',
    id: '112923',
    parameters: pageAndPageSizeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "date" parameter is specified',
    id: '112925',
    parameters: parameters.validDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "countryCode" parameter is specified',
    id: '112926',
    parameters: parameters.validCountryCodeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for all valid parameters',
    id: '112930',
    parameters: parameters.allValidParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'When "countryCode" parameter is invalid, then returns 0 records',
    id: '112933',
    parameters: parameters.invalidCountryCodeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'When "countryCode" parameter is invalid and "date" parameter is valid, then returns 0 records',
    id: '112938',
    parameters: parameters.invalidCountryCodeAndValidDateParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
];

export const errorParameterScenarios: PerdiemratesParameterScenarios[] = [
  {
    name: 'When "date" parameter is invalid, then returns "BAD_REQUEST"',
    id: '112932',
    parameters: parameters.invalidDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When all parameters are missing, then returns "INTERNAL_SERVER_ERROR"',
    id: '112934',
    parameters: {},
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "date" parameter is invalid and "countryCode" parameter is valid, then returns "BAD_REQUEST"',
    id: '112938',
    parameters: parameters.invalidDateAndValidCountryCodeParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];