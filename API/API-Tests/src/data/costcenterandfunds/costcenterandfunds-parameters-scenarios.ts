import { HttpStatusCode } from '@data/statusCodes';
import { CostCenterAndFundsParameters } from '@interfaces/CostCenterAndFunds';
import { BaseScenario } from '@interfaces/Scenarios';
import { pageAndPageSizeParameter } from '@data/parameters';
import * as parameters from '@data/costcenterandfunds/costcenterandfunds-parameters';

interface CostCenterAndFundsScenarios extends BaseScenario {
    id: string;
    parameters: CostCenterAndFundsParameters;
    expectedLeastLength?: number;
    errorType?: string;
}

export const parameterScenarios: CostCenterAndFundsScenarios[] = [
  {
    name: 'Response has at least 1 record when no parameters are specified',
    id: '108861',
    parameters: pageAndPageSizeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when all valid parameters are specified',
    id: '108862',
    parameters: parameters.allValidParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "projectReferenceId" parameter is specified',
    id: '108863',
    parameters: parameters.validProjectReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "workplanTaskName" parameter is specified',
    id: '108864',
    parameters: parameters.validWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "grantReferenceId" parameter is specified',
    id: '108865',
    parameters: parameters.validGrantReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "costCenterReferenceId" parameter is specified',
    id: '108866',
    parameters: parameters.validCostCenterReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "grantName" parameter is specified',
    id: '108867',
    parameters: parameters.validGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "workplanTaskNumber" parameter is specified',
    id: '108868',
    parameters: parameters.validWorkplanTaskNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "projectName" parameter is specified',
    id: '108869',
    parameters: parameters.validProjectNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "costCenterName" parameter is specified',
    id: '108870',
    parameters: parameters.validCostCenterNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should contain at least 1 record for valid "workplanTaskNumber" and "workplanTaskName" parameters',
    id: '108871',
    parameters: parameters.validWorkplanTaskNumberAndWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should contain at least 1 record for valid "grantReferenceId" and "grantName" parameters',
    id: '108872',
    parameters: parameters.validGrantReferenceIdAndGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "projectReferenceId" parameter',
    id: '108873',
    parameters: parameters.invalidProjectReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "workplanTaskName" parameter',
    id: '108874',
    parameters: parameters.invalidWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "grantReferenceId" parameter',
    id: '108875',
    parameters: parameters.invalidGrantReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "costCenterReferenceId" parameter',
    id: '108876',
    parameters: parameters.invalidCostCenterReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "grantName" parameter',
    id: '108877',
    parameters: parameters.invalidGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "workplanTaskNumber" parameter',
    id: '108878',
    parameters: parameters.invalidWorkplanTaskNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "projectName" parameter',
    id: '108879',
    parameters: parameters.invalidProjectNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "costCenterName" parameter',
    id: '108880',
    parameters: parameters.invalidCostCenterNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "workplanTaskNumber" and "workplanTaskName" parameters',
    id: '108881',
    parameters: parameters.invalidWorkplanTaskNumberAndWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "workplanTaskNumber" and valid "workplanTaskName" parameters',
    id: '108882',
    parameters: parameters.invalidWorkplanTaskNumberAndValidWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for valid "workplanTaskNumber" and invalid "workplanTaskName" parameters',
    id: '108883',
    parameters: parameters.validWorkplanTaskNumberAndInvalidWorkplanTaskNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "grantReferenceId" and "grantName" parameters',
    id: '108884',
    parameters: parameters.invalidGrantReferenceIdAndGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "grantReferenceId" and valid "grantName" parameters',
    id: '108885',
    parameters: parameters.invalidGrantReferenceIdAndValidGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for valid "grantReferenceId" and invalid "grantName" parameters',
    id: '108886',
    parameters: parameters.validGrantReferenceIdAndInvalidGrantNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
];