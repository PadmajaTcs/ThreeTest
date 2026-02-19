import { TravelRequestsParameters } from '@interfaces/TravelRequests';
import { INVALID } from '../constant-messages';
import { FORMATED_DATES } from '../dates';

export const validSource = 'WD';
export const validUserId = '31f6358a-7470-4d97-b2d6-005edfb956e5';

export enum View {
  All = 'ALL',
  Active = 'ACTIVE',
  ActiveApproved = 'ACTIVEAPPROVED',
  Pending = 'PENDING',
  Unsubmitted = 'UNSUBMITTED',
  Approved = 'APPROVED',
  Canceled = 'CANCELED',
  Closed = 'CLOSED',
}

export enum SortField {
  StartDate = 'startDate',
  ApprovalStatus = 'approvalStatus',
  RequestId = 'requestId',
}

export enum SortOrder {
  Desc = 'DESC',
  Asc = 'ASC',
}

export const invalidViewParameter: TravelRequestsParameters = {
  view: INVALID as any,
};

export const viewAllParameter: TravelRequestsParameters = {
  view: View.All,
};

export const validSourceParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  source: validSource,
};

export const invalidSourceParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  source: INVALID,
};

export const validUserIdParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  userId: validUserId,
};

export const invalidUserIdParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  userId: INVALID,
};

export const invalidUserIdAndValidSourceParametersSet: TravelRequestsParameters = {
  ...invalidUserIdParametersSet,
  ...validSourceParametersSet,
};

export const invalidSourceAndValidUserIdParametersSet: TravelRequestsParameters = {
  ...validUserIdParametersSet,
  ...invalidSourceParametersSet,
};

export const allValidParameters: TravelRequestsParameters = {
  ...validUserIdParametersSet,
  ...validSourceParametersSet,
};

export const validModifiedBeforeDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  modifiedBefore: FORMATED_DATES.startOf2024Short,
};

export const validModifiedAfterDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  modifiedAfter: FORMATED_DATES.startOf2024Short,
};

export const validStartDateSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.StartDate,
};

export const validRequestIdSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.RequestId,
};

export const validApprovalStatusSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.ApprovalStatus,
};

export const validAscStartDateSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.StartDate,
  sortOrder: SortOrder.Asc
};

export const validAscRequestIdSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.RequestId,
  sortOrder: SortOrder.Asc
};

export const validAscApprovalStatusSortFieldDateParametersSet: TravelRequestsParameters = {
  ...viewAllParameter,
  sortField: SortField.ApprovalStatus,
  sortOrder: SortOrder.Asc
};