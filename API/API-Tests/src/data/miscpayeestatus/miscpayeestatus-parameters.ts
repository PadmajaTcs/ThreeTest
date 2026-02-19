import { MiscPayeeStatusParameters } from '@interfaces/MiscPayeeStatus';
import { FORMATED_DATES } from '@data/dates';
import { INVALID } from '../constant-messages';

const COMPANY_REFERENCE_ID = 'CO-WHO';
const REQUEST_EXPRESS_PAY = '0';
const REQUEST_NUMBER = 'MPR-0000000001';
const EXTERNAL_REFERENCE = 'RH TEST External Reference';
const REFERENCE_ID = 'MISCELLANEOUS_PAYMENT_REQUEST-6-1';
const MISCELLANEOUS_PAYEE_ID = 'MISCELLANEOUS_PAYEE-6-1';

enum DocumentStatusId {
  InProgress = 'IN PROGRESS',
  Draft = 'DRAFT',
}

enum DocumentPaymentStatusId {
  Unpaid = 'UNPAID',
  Paid = 'PAID',
}

export const validCompanyReferenceIdParameter: MiscPayeeStatusParameters = {
  companyReferenceId: COMPANY_REFERENCE_ID
};

export const invalidCompanyReferenceIdParameter: MiscPayeeStatusParameters = {
  companyReferenceId: INVALID
};

export const validLastUpdatedTimeParameter: MiscPayeeStatusParameters = {
  lastUpdatedTime: FORMATED_DATES.june2023InDateTime
};

export const invalidLastUpdatedTimeParameter: MiscPayeeStatusParameters = {
  lastUpdatedTime: FORMATED_DATES.invalidDateTime,
};

export const validCurrentMomentParameter: MiscPayeeStatusParameters = {
  currentMoment: FORMATED_DATES.todayInDateTime,
};

export const invalidCurrentMomentParameter: MiscPayeeStatusParameters = {
  currentMoment: FORMATED_DATES.invalidDateTime,
};

export const validRequestExpressPayParameter: MiscPayeeStatusParameters = {
  requestExpressPay: REQUEST_EXPRESS_PAY,
};

export const invalidRequestExpressPayParameter: MiscPayeeStatusParameters = {
  requestExpressPay: INVALID,
};

export const validRequestNumberParameter: MiscPayeeStatusParameters = {
  requestNumber: REQUEST_NUMBER,
};

export const invalidRequestNumberParameter: MiscPayeeStatusParameters = {
  requestNumber: INVALID
};

export const validExternalReferenceParameter: MiscPayeeStatusParameters = {
  externalReference: EXTERNAL_REFERENCE,
};

export const invalidExternalReferenceParameter: MiscPayeeStatusParameters = {
  externalReference: INVALID
};

export const validReferenceIdParameter: MiscPayeeStatusParameters = {
  referenceId: REFERENCE_ID,
};

export const invalidReferenceIdParameter: MiscPayeeStatusParameters = {
  referenceId: INVALID,
};

export const validMiscellaneousPayeeIdParameter: MiscPayeeStatusParameters = {
  miscellaneousPayeeId: MISCELLANEOUS_PAYEE_ID,
};

export const invalidMiscellaneousPayeeIdParameter: MiscPayeeStatusParameters = {
  miscellaneousPayeeId: INVALID,
};

export const validDraftDocumentStatusIdParameter: MiscPayeeStatusParameters = {
  documentStatusId: DocumentStatusId.Draft
};

export const validApprovedDocumentStatusIdParameter: MiscPayeeStatusParameters = {
  documentStatusId: DocumentStatusId.InProgress
};

export const invalidDocumentStatusIdParameter: MiscPayeeStatusParameters = {
  documentStatusId: INVALID
};

export const validUnpaidDocumentPaymentStatusIdParameter: MiscPayeeStatusParameters = {
  documentPaymentStatusId: DocumentPaymentStatusId.Unpaid
};

export const validPaidDocumentPaymentStatusIdParameter: MiscPayeeStatusParameters = {
  documentPaymentStatusId: DocumentPaymentStatusId.Paid
};

export const invalidDocumentPaymentStatusIdParameter: MiscPayeeStatusParameters = {
  documentPaymentStatusId: INVALID
};

export const invalidRequestNumberAndValidUnpaidDocumentPaymentStatusIdParameters: MiscPayeeStatusParameters = {
  ...invalidRequestNumberParameter,
  ...validUnpaidDocumentPaymentStatusIdParameter,
};

export const invalidExternalReferenceAndValidApprovedDocumentStatusIdParameters: MiscPayeeStatusParameters = {
  ...invalidExternalReferenceParameter,
  ...validApprovedDocumentStatusIdParameter,
};

export const invalidReferenceIdAndValidMiscellaneousPayeeIdParameters: MiscPayeeStatusParameters = {
  ...invalidReferenceIdParameter,
  ...validMiscellaneousPayeeIdParameter,
};

export const invalidRequestExpressPayAndValidCompanyReferenceIdParameters: MiscPayeeStatusParameters = {
  ...invalidRequestExpressPayParameter,
  ...validCompanyReferenceIdParameter,
};

export const invalidCurrentMomentAndValidLastUpdatedTimeParameters: MiscPayeeStatusParameters = {
  ...invalidCurrentMomentParameter,
  ...validLastUpdatedTimeParameter,
};

export const allValidParameters: MiscPayeeStatusParameters = {
  ...validCompanyReferenceIdParameter,
  ...validLastUpdatedTimeParameter,
  ...validCurrentMomentParameter,
  ...validRequestExpressPayParameter,
  ...validRequestNumberParameter,
  ...validExternalReferenceParameter,
  ...validReferenceIdParameter,
  ...validMiscellaneousPayeeIdParameter,
  ...validApprovedDocumentStatusIdParameter,
  ...validUnpaidDocumentPaymentStatusIdParameter,
};