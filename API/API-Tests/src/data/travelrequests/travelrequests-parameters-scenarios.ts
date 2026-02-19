import { TravelRequestsParameters } from '@interfaces/TravelRequests';
import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, HTTP_BAD_REQUEST } from '@data/constant-messages';
import * as parameters from '@data/travelrequests/travelrequests-parameters';
import { BaseScenario } from '@interfaces/Scenarios';

interface TravelRequestsParameterScenarios extends BaseScenario {
  id: string;
  parameters: TravelRequestsParameters;
  expectedLeastLength?: number;
  errorType?: string;
  sortBy?: string;
  orderBy?: string;
}

export const parameterScenarios: TravelRequestsParameterScenarios[] = [
  /*
  // XXX: No valid "userId", integration on hold
  {
    name: 'Response has at least 1 record when all valid parameters are specified',
    id: '98663',
    parameters: parameters.allValidParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "userId" parameter is specified',
    id: '98667',
    parameters: parameters.validUserIdParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  //** */
  {
    name: 'Response has at least 1 record when only "view" parameter is specified',
    id: '98664',
    parameters: parameters.viewAllParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "source" parameter is specified',
    id: '98666',
    parameters: parameters.validSourceParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: TravelRequestsParameterScenarios[] = [
// TODO: Make sure that 'view' parameter has default value
  {
    name: 'When no parameters are specified, then returns "BAD_REQUEST"',
    id: '98662',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "view" parameter is invalid, then returns "BAD_REQUEST"',
    id: '98665',
    parameters: parameters.invalidViewParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "userId" parameter is invalid, then returns "HTTP:BAD_REQUEST"',
    id: '98668',
    parameters: parameters.invalidUserIdParametersSet,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: HTTP_BAD_REQUEST,
  },
  {
    name: 'When "userId" is invalid and "source" is valid, then returns "HTTP:BAD_REQUEST"',
    id: '98669',
    parameters: parameters.invalidUserIdAndValidSourceParametersSet,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: HTTP_BAD_REQUEST,
  },
];

export const sortingScenarios: TravelRequestsParameterScenarios[] = [
  {
    name: 'Response should have sorted records by "startDate" field in descending order',
    id: '98656',
    parameters: parameters.validStartDateSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'startDate',
    orderBy: 'descending',
  },
  {
    name: 'Response should have sorted records by "requestId" field in descending order',
    id: '98657',
    parameters: parameters.validRequestIdSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'requestId',
    orderBy: 'descending',
  },
  {
    name: 'Response should have sorted records by "approvalStatus" field in descending order',
    id: '98658',
    parameters: parameters.validApprovalStatusSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'approvalStatus',
    orderBy: 'descending',
  },
  {
    name: 'Response should have sorted records by "startDate" field in ascending order',
    id: '98659',
    parameters: parameters.validAscStartDateSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'startDate',
    orderBy: 'ascending',
  },
  {
    name: 'Response should have sorted records by "requestId" field in ascending order',
    id: '98660',
    parameters: parameters.validAscRequestIdSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'requestId',
    orderBy: 'ascending',
  },
  {
    name: 'Response should have sorted records by "approvalStatus" field in ascending order',
    id: '98661',
    parameters: parameters.validAscApprovalStatusSortFieldDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    sortBy: 'approvalStatus',
    orderBy: 'ascending',
  },
];
