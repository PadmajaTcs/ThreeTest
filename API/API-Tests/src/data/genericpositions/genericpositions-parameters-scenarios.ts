import { GenericPositionsParameters } from '@interfaces/GenericPositions';
import { HttpStatusCode } from '@data/statusCodes';
import * as parameters from '@data/genericpositions/genericpositions-parameters';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import { BaseScenario } from '@interfaces/Scenarios';

interface GenericPositionsParameterScenarios extends BaseScenario {
  id: string;
  parameters: GenericPositionsParameters;
  expectedLeastLength?: number | null;
  errorType?: string;
}

export const parameterScenarios: GenericPositionsParameterScenarios[] = [
  {
    name: 'Response has at least 1 record for "staffingStatus"="filled" parameter',
    id: '98537',
    parameters: parameters.filledStaffingStatusParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="open" parameter',
    id: '98539',
    parameters: parameters.openStaffingStatusParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="closed" parameter',
    id: '95838',
    parameters: parameters.closedStaffingStatusParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /* 
  * FIXME: Returns 0 records
 {
    name: 'Response has at least 1 record for "staffingStatus"="frozen" parameter',
    id: '95839',
    parameters: parameters.frozenStaffingStatusParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  {
    name: 'Response has at least 1 record when "lastFunctionallyUpdated" parameter is specified',
    id: '98540',
    parameters: parameters.validLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="filled" and "workerType"="Employee" parameters',
    id: '98542',
    parameters: parameters.filledStaffingStatusAndEmployeeWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="open" and "workerType"="Employee" parameters',
    id: '95840',
    parameters: parameters.openStaffingStatusAndEmployeeWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="closed" and "workerType"="Employee" parameters',
    id: '95841',
    parameters: parameters.closedStaffingStatusAndEmployeeWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /* 
  * FIXME: Returns 0 records
 {
    name: 'Response has at least 1 record for "staffingStatus"="frozen" and "workerType"="Employee" parameters',
    id: '95842',
    parameters: parameters.frozenStaffingStatusAndEmployeeWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  {
    name: 'Response has at least 1 record for "staffingStatus"="filled" and "workerType"="Affiliate" parameters',
    id: '95843',
    parameters: parameters.filledStaffingStatusAndAffiliateWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="open" and "workerType"="Affiliate" parameters',
    id: '95844',
    parameters: parameters.openStaffingStatusAndAffiliateWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /*  
  * FIXME: Returns 0 records
 {
    name: 'Response has at least 1 record for "staffingStatus"="closed" and "workerType"="Affiliate" parameters',
    id: '95845',
    parameters: parameters.closedStaffingStatusAndAffiliateWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  /* {
    name: 'Response has at least 1 record for "staffingStatus"="frozen" and "workerType"="Affiliate" parameters',
    id: '95846',
    parameters: parameters.frozenStaffingStatusAndAffiliateWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  {
    name: 'Response has at least 1 record for all valid parameters with "staffingStatus"="filled"',
    id: '98543',
    parameters: parameters.allValidParametersWithFilledStaffingStatus,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for all valid parameters with "staffingStatus"="open"',
    id: '112201',
    parameters: parameters.allValidParametersWithOpenStaffingStatus,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for all valid parameters with "staffingStatus"="closed"',
    id: '112202',
    parameters: parameters.allValidParametersWithClosedStaffingStatus,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /*
   * FIXME: Returns 0 records
   {
    name: 'Response has at least 1 record for all valid parameters with "staffingStatus"="frozen"',
    id: '112203 ',
    parameters: parameters.allValidParametersWithFrozenStaffingStatus,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  {
    name: 'Response has at least 1 record when only pagination parameters are specified',
    id: '111931',
    parameters: parameters.requiredParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "workerType"="Employee" is specified',
    id: '111932',
    parameters: parameters.employeeWorkerTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "workerType"="Affiliate" is specified',
    id: '112204',
    parameters: parameters.affiliateWorkerTypeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="filled" and "lastFunctionallyUpdated" parameters',
    id: '111933',
    parameters: parameters.filledStaffingStatusAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="open" and "lastFunctionallyUpdated" parameters',
    id: '112198',
    parameters: parameters.openStaffingStatusAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "staffingStatus"="closed" and "lastFunctionallyUpdated" parameters',
    id: '112199',
    parameters: parameters.closedStaffingStatusAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  /*
   * FIXME: Returns 0 records
  {
    name: 'Response has at least 1 record for "staffingStatus"="frozen" and "lastFunctionallyUpdated" parameters',
    id: '112200',
    parameters: parameters.frozenStaffingStatusAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  }, */
  {
    name: 'Response has at least 1 record for "workerType"="Employee" and "lastFunctionallyUpdated" parameters',
    id: '111934',
    parameters: parameters.employeeWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "workerType"="Affiliate" and "lastFunctionallyUpdated" parameters',
    id: '112205',
    parameters: parameters.affiliateWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for valid "positionId" parameter',
    id: '95834',
    parameters: parameters.positionIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "positionId" parameter is specified',
    id: '95837',
    parameters: parameters.invalidPositionIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
];

export const errorParameterScenarios: GenericPositionsParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "INTERNAL_SERVER_ERROR"',
    id: '95833',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "staffingStatus" is invalid, then returns "BAD_REQUEST"',
    id: '98544',
    parameters: parameters.invalidStaffingStatusParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "staffingStatus" is invalid and "lastFunctionallyUpdated" is valid then returns "BAD_REQUEST"',
    id: '111935',
    parameters: parameters.invalidStaffingStatusParameterAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "staffingStatus" is invalid and "workerType"="Employee" is valid then returns "BAD_REQUEST"',
    id: '111936',
    parameters: parameters.invalidStaffingStatusParameterAndValidEmployeeWorkerTypeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "staffingStatus" is invalid, "workerType"="Employee" and "lastFunctionallyUpdated" are valid then returns "BAD_REQUEST"',
    id: '111937',
    parameters: parameters.invalidStaffingStatusAndValidEmployeeWorkerTypAndLastFunctionallyUpdatedParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "workerType" is invalid, then returns "BAD_REQUEST"',
    id: '98545',
    parameters: parameters.invalidWorkerTypeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "workerType" is invalid and "staffingStatus"="filled" is valid, then returns "BAD_REQUEST"',
    id: '111938',
    parameters: parameters.invalidWorkerTypeParameterAndValidFilledStaffingStatusParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "workerType" is invalid and "lastFunctionallyUpdated" is valid, then returns "BAD_REQUEST"',
    id: '111939',
    parameters: parameters.invalidWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "workerType" is invalid, "lastFunctionallyUpdated" and "staffingStatus"="filled" are valid, then returns "BAD_REQUEST"',
    id: '111941',
    parameters: parameters.invalidWorkerTypeAndValidFilledStaffingStatusAndLastFunctionallyUpdatedParameters,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '98547',
    parameters: parameters.invalidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date and "staffingStatus"="filled" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '111942',
    parameters: parameters.invalidLastFunctionallyUpdatedParameterAndValidFilledStaffingStatus,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date and "workerType"="Employee" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '111943',
    parameters: parameters.invalidLastFunctionallyUpdatedParameterAndValidEmployeeWorkerTypeParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date, "staffingStatus"="filled" and "workerType"="Employee" are valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '111944',
    parameters: parameters.invalidLastFunctionallyUpdatedAndValidFilledStaffingStatusAndEmployeeWorkerTypeParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];