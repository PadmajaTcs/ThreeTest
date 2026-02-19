import { BaseScenario } from '@interfaces/Scenarios';
import { MiscPayeeStatusParameters } from '@interfaces/MiscPayeeStatus';
import * as parameters from '@data/miscpayeestatus/miscpayeestatus-parameters';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '../constant-messages';

interface MiscPayeeStatusParameterScenarios extends BaseScenario {
  id: string;
  parameters: MiscPayeeStatusParameters;
  expectedLeastLength?: number | null;
  errorType?: string;
}

export const parameterScenarios: MiscPayeeStatusParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when no parameters are specified',
    id: '98869',
    parameters: {},
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "companyReferenceId" parameter is specified',
    id: '98870',
    parameters: parameters.validCompanyReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "lastUpdatedTime" parameter is specified',
    id: '98872',
    parameters: parameters.validLastUpdatedTimeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "currentMoment" parameter is specified',
    id: '98874',
    parameters: parameters.validCurrentMomentParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "requestExpressPay" parameter is specified',
    id: '98876',
    parameters: parameters.validRequestExpressPayParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "requestNumber" parameter is specified',
    id: '98878',
    parameters: parameters.validRequestNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "requestNumber" parameter is specified',
    id: '98879',
    parameters: parameters.invalidRequestNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'Response has at least 1 record when valid "externalReference" parameter is specified',
    id: '98880',
    parameters: parameters.validExternalReferenceParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "externalReference" parameter is specified',
    id: '98881',
    parameters: parameters.invalidExternalReferenceParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'Response has at least 1 record when valid "referenceId" parameter is specified',
    id: '98882',
    parameters: parameters.validReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "referenceId" parameter is specified',
    id: '98883',
    parameters: parameters.invalidReferenceIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'Response has at least 1 record when valid "miscellaneousPayeeId" parameter is specified',
    id: '98884',
    parameters: parameters.validMiscellaneousPayeeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "documentStatusId"="DRAFT" parameter',
    id: '98886',
    parameters: parameters.validDraftDocumentStatusIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "documentStatusId"="APPROVED" parameter',
    id: '98887',
    parameters: parameters.validApprovedDocumentStatusIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "documentStatusId" parameter is specified',
    id: '98888',
    parameters: parameters.invalidDocumentStatusIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'Response has at least 1 record for "documentPaymentStatusId"="UNPAID" parameter',
    id: '98889',
    parameters: parameters.validUnpaidDocumentPaymentStatusIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "documentPaymentStatusId"="PAID" parameter',
    id: '98890',
    parameters: parameters.validPaidDocumentPaymentStatusIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "requestNumber" and valid "documentPaymentStatusId" parameters are specified',
    id: '98892',
    parameters: parameters.invalidRequestNumberAndValidUnpaidDocumentPaymentStatusIdParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'No records returned when invalid "externalReference" and valid "documentStatusId" parameters are specified',
    id: '98893',
    parameters: parameters.invalidExternalReferenceAndValidApprovedDocumentStatusIdParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
  {
    name: 'No records returned when invalid "referenceId" and valid "miscellaneousPayeeId" parameters are specified',
    id: '98894',
    parameters: parameters.invalidReferenceIdAndValidMiscellaneousPayeeIdParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: null,
  },
];

export const errorParameterScenarios: MiscPayeeStatusParameterScenarios[] = [
  {
    name: 'When "companyReferenceId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98871',
    parameters: parameters.invalidCompanyReferenceIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "lastUpdatedTime" parameter is invalid, then returns "BAD_REQUEST"',
    id: '98873',
    parameters: parameters.invalidLastUpdatedTimeParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "currentMoment" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98875',
    parameters: parameters.invalidCurrentMomentParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "requestExpressPay" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98877',
    parameters: parameters.invalidRequestExpressPayParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "miscellaneousPayeeId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98885',
    parameters: parameters.invalidMiscellaneousPayeeIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "documentPaymentStatusId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98891',
    parameters: parameters.invalidDocumentPaymentStatusIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "requestExpressPay" is invalid and "companyReferenceId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98895',
    parameters: parameters.invalidRequestExpressPayAndValidCompanyReferenceIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "currentMoment" is invalid and "lastUpdatedTime" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98896',
    parameters: parameters.invalidCurrentMomentAndValidLastUpdatedTimeParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];