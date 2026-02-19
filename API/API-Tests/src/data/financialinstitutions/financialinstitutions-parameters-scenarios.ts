import { FinancialInstitutionsParameters } from '@interfaces/FinancialInstitutions';
import { HttpStatusCode } from '@data/statusCodes';
import { INVALID_DATE_FORMAT } from '@data/constant-messages';
import * as parameters from '@data/financialinstitutions/financialinstitutions-parameters';
import { BaseScenario } from '@interfaces/Scenarios';

interface FinancialInstitutionsParameterScenarios extends BaseScenario {
  id: string;
  parameters: FinancialInstitutionsParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: FinancialInstitutionsParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when no parameters are specified',
    id: '98761',
    parameters: {},
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "asOfEffectiveDate" parameter is specified',
    id: '98762',
    parameters: parameters.validAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "asOfEntryDateTime" parameter is specified',
    id: '98763',
    parameters: parameters.validAsOfEntryDateTimeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "asOfEffectiveDate" and "asOfEntryDateTime" parameters are specified',
    id: '98766',
    parameters: parameters.validAsOfEntryDateTimeAsOfEffectiveDateAndParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: FinancialInstitutionsParameterScenarios[] = [
  {
    name: 'When "asOfEffectiveDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98764',
    parameters: parameters.invalidAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "asOfEntryDateTime" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98765',
    parameters: parameters.invalidAsOfEntryDateTimeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "asOfEffectiveDate" is invalid and "asOfEntryDateTime" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98767',
    parameters: parameters.invalidAsOfEffectiveDateAndValidAsOfEntryDateTimeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "asOfEntryDateTime" is invalid and "asOfEffectiveDate" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98768',
    parameters: parameters.invalidAsOfEntryDateTimeAndValidAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "asOfEntryDateTime" and "asOfEffectiveDate" are invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98769',
    parameters: parameters.invalidAsOfEntryDateTimeAndAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
];