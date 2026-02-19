import { BaseScenario } from '@interfaces/Scenarios';
import { PayrollInputsParameters } from '@interfaces/Payrollinputs';
import * as parameters from '@data/payrollinputs/payrollinputs-parameters';
import { HttpStatusCode } from '../statusCodes';
import { INTERNAL_SERVER_ERROR, INVALID_DATE_FORMAT } from '../constant-messages';

interface PayrollInputsParameterScenarios extends BaseScenario {
  id: string;
  parameters: PayrollInputsParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: PayrollInputsParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when no parameters are specified',
    id: '99111',
    parameters: {},
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "piid" parameter is specified',
    id: '99112',
    parameters: parameters.validPiIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "employeeId" parameter is specified',
    id: '99114',
    parameters: parameters.validEmployeeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "deduction" parameter is specified',
    id: '99116',
    parameters: parameters.validDeductionParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "earning" parameter is specified',
    id: '99118',
    parameters: parameters.validEarningParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "startDate" parameter is specified',
    id: '99120',
    parameters: parameters.validStartDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "endDate" parameter is specified',
    id: '99122',
    parameters: parameters.validEndDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "openEnded=true" parameter is specified',
    id: '103905',
    parameters: parameters.openEndedTrueParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "asOfEffectiveDate" parameter is specified',
    id: '113249',
    parameters: parameters.validAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "asOfEntryDatetime" parameter is specified',
    id: '113250',
    parameters: parameters.validAsOfEntryDatetimeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: PayrollInputsParameterScenarios[] = [
  {
    name: 'When "piid" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99113',
    parameters: parameters.invalidPiIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "employeeId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99115',
    parameters: parameters.invalidEmployeeIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "deduction" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99117',
    parameters: parameters.invalidDeductionParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "earning" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99119',
    parameters: parameters.invalidEarningParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "startDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '99121',
    parameters: parameters.invalidStartDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "endDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '99123',
    parameters: parameters.invalidEndDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "earning" is invalid and "piid" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99124',
    parameters: parameters.invalidEarningAndValidPiIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "deduction" is invalid and "employeeId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '99125',
    parameters: parameters.invalidDeductionAndValidEmployeeIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "asOfEffectiveDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '103787',
    parameters: parameters.invalidAsOfEffectiveDateParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
  {
    name: 'When "asOfEntryDatetime" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '103788',
    parameters: parameters.invalidAsOfEntryDatetimeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: INVALID_DATE_FORMAT,
  },
];