import { DutyStationParameters } from '@interfaces/DutyStation';
import { HttpStatusCode } from '@data/statusCodes';
import { INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import * as parameters from '@data/dutystation/dutystations-parameters';
import { BaseScenario } from '@interfaces/Scenarios';

interface DutyStationParameterScenarios extends BaseScenario {
  id: string;
  parameters: DutyStationParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: DutyStationParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when "startdate" parameter is specified',
    id: '98731',
    parameters: parameters.validStartDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when "lastFunctionallyUpdated" parameter is specified',
    id: '98733',
    parameters: parameters.validLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: DutyStationParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "INTERNAL_SERVER_ERROR"',
    id: '98730',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "startdate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98732',
    parameters: parameters.invalidStartDateParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98734',
    parameters: parameters.invalidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];
