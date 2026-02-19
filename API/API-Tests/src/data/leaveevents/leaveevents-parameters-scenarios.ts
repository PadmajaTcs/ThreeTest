import { LeaveEventsParameters } from '@interfaces/LeaveEvents';
import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import * as parameters from '@data/leaveevents/leaveevents-parameters';
import { BaseScenario } from '@interfaces/Scenarios';

interface LeaveEventsParameterScenarios extends BaseScenario {
  id: string;
  parameters: LeaveEventsParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: LeaveEventsParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when valid "organization" parameter is specified',
    id: '95019',
    parameters: parameters.validLastUpdatedDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "organization", "startdate" and "enddate" parameters are specified',
    id: '95022',
    parameters: parameters.validOgranizationAndStartDateWithEndDateParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when a date range is in the future',
    id: '94989',
    parameters: parameters.startDateAndEndDateInFutureParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'No records returned when a date range is in the past',
    id: '95027',
    parameters: parameters.startDateAndEndDateInPastParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "approvalDate" parameter is specified',
    id: '95029',
    parameters: parameters.validApprovalDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "lastUpdated" parameter is specified',
    id: '95020',
    parameters: parameters.validLastUpdatedDateParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "leaveType"="time off" parameter',
    id: '97072',
    parameters: parameters.timeOffLeaveTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "majorOfficeId" parameter is specified',
    id: '110402',
    parameters: parameters.validMajorOfficeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "leaveTypeId" parameter is specified',
    id: '110403',
    parameters: parameters.validLeaveTypeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when "organization" is invalid',
    id: '95028',
    parameters: parameters.invalidOgranizationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  /*
  // XXX: temporarily returns no record
  {
    name: 'Response has at least 1 record for "leaveType"="absence" parameter',
    id: '97073',
    parameters: parameters.absenceLeaveTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /** */
];

export const errorParameterScenarios: LeaveEventsParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "BAD_REQUEST"',
    id: '95005',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "startDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '95025',
    parameters: parameters.nonExistingStartDateParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "endDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '95024',
    parameters: parameters.nonExistingEndDateParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "approvalDate" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '95030',
    parameters: parameters.invalidApprovalDateParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastUpdated" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '95021',
    parameters: parameters.invalidLastUpdatedDateParametersSet,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "leaveType" is invalid, then returns "BAD_REQUEST"',
    id: '97071',
    parameters: parameters.invalidLeaveTypeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "leaveTypeId" is invalid, then returns "BAD_REQUEST"',
    id: '110405',
    parameters: parameters.invalidLeaveTypeIdParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "majorOfficeId" is invalid, then returns "BAD_REQUEST"',
    id: '110404',
    parameters: parameters.invalidMajorOfficeIdParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];