import { GenericPositionsParameters } from '@interfaces/GenericPositions';
import { FORMATED_DATES } from '../dates';
import { INVALID } from '../constant-messages';
import { pageAndPageSizeParameter } from '@data/parameters';

enum StaffingStatus {
  Filled = 'filled',
  Open = 'open',
  Closed = 'closed',
  Frosen = 'frozen'
}

enum WorkerType {
  Employee = 'Employee',
  Affiliate = 'Affiliate',
}

export const requiredParameters: GenericPositionsParameters = {
  implementation: 'new',
  ...pageAndPageSizeParameter,
};

export const positionIdParameter: GenericPositionsParameters = {
  ...requiredParameters,
  positionId: 'EM.S379913'
};

export const openStaffingStatusParameter: GenericPositionsParameters = {
  ...requiredParameters,
  staffingStatus: [StaffingStatus.Open],
};

export const filledStaffingStatusParameter: GenericPositionsParameters = {
  ...requiredParameters,
  staffingStatus: [StaffingStatus.Filled],
};

export const employeeWorkerTypeParameter: GenericPositionsParameters = {
  ...requiredParameters,
  workerType: [WorkerType.Employee],
};

export const affiliateWorkerTypeParameter: GenericPositionsParameters = {
  ...requiredParameters,
  workerType: [WorkerType.Affiliate],
};

export const invalidStaffingStatusParameter: GenericPositionsParameters = {
  ...requiredParameters,
  staffingStatus: INVALID as any,
};

export const invalidStaffingStatusParameterAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
  staffingStatus: INVALID as any,
};

export const invalidStaffingStatusParameterAndValidEmployeeWorkerTypeParameter: GenericPositionsParameters = {
  ...requiredParameters,
  workerType: [WorkerType.Employee],
  staffingStatus: INVALID as any,
};

export const invalidStaffingStatusAndValidEmployeeWorkerTypAndLastFunctionallyUpdatedParameters: GenericPositionsParameters = {
  ...requiredParameters,
  workerType: [WorkerType.Employee],
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
  staffingStatus: INVALID as any,
};

export const invalidWorkerTypeParameter: GenericPositionsParameters = {
  workerType: INVALID as any,
};

export const invalidPositionIdParameter: GenericPositionsParameters = {
  ...requiredParameters,
  positionId: INVALID as any,
};

export const invalidWorkerTypeParameterAndValidFilledStaffingStatusParameter: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  workerType: INVALID as any,
};

export const invalidWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  lastFunctionallyUpdated: FORMATED_DATES.todayMatcher,
  workerType: INVALID as any,
};

export const invalidWorkerTypeAndValidFilledStaffingStatusAndLastFunctionallyUpdatedParameters: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
  workerType: INVALID as any,
};

export const invalidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.nonExistingDateTime,
};

export const invalidLastFunctionallyUpdatedParameterAndValidFilledStaffingStatus: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.nonExistingDateTime,
};

export const invalidLastFunctionallyUpdatedParameterAndValidEmployeeWorkerTypeParameter: GenericPositionsParameters = {
  workerType: [WorkerType.Employee],
  lastFunctionallyUpdated: FORMATED_DATES.nonExistingDateTime,
};

export const invalidLastFunctionallyUpdatedAndValidFilledStaffingStatusAndEmployeeWorkerTypeParameters: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  workerType: [WorkerType.Employee],
  lastFunctionallyUpdated: FORMATED_DATES.nonExistingDateTime,
};

export const closedStaffingStatusParameter: GenericPositionsParameters = {
  ...requiredParameters,
  staffingStatus: [StaffingStatus.Closed],
};

export const frozenStaffingStatusParameter: GenericPositionsParameters = {
  ...requiredParameters,
  staffingStatus: [StaffingStatus.Frosen],
};

export const validLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...requiredParameters,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const filledStaffingStatusAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const openStaffingStatusAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...openStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const closedStaffingStatusAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...closedStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const frozenStaffingStatusAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...frozenStaffingStatusParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const employeeWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...employeeWorkerTypeParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const affiliateWorkerTypeParameterAndValidLastFunctionallyUpdatedParameter: GenericPositionsParameters = {
  ...affiliateWorkerTypeParameter,
  lastFunctionallyUpdated: FORMATED_DATES.startOf2024Short,
};

export const filledStaffingStatusAndEmployeeWorkerTypeParameters: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  ...employeeWorkerTypeParameter
};

export const openStaffingStatusAndEmployeeWorkerTypeParameters: GenericPositionsParameters = {
  ...openStaffingStatusParameter,
  ...employeeWorkerTypeParameter
};

export const closedStaffingStatusAndEmployeeWorkerTypeParameters: GenericPositionsParameters = {
  ...closedStaffingStatusParameter,
  ...employeeWorkerTypeParameter
};

export const frozenStaffingStatusAndEmployeeWorkerTypeParameters: GenericPositionsParameters = {
  ...frozenStaffingStatusParameter,
  ...employeeWorkerTypeParameter
};

export const filledStaffingStatusAndAffiliateWorkerTypeParameters: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  ...affiliateWorkerTypeParameter
};

export const openStaffingStatusAndAffiliateWorkerTypeParameters: GenericPositionsParameters = {
  ...openStaffingStatusParameter,
  ...affiliateWorkerTypeParameter
};

export const closedStaffingStatusAndAffiliateWorkerTypeParameters: GenericPositionsParameters = {
  ...closedStaffingStatusParameter,
  ...affiliateWorkerTypeParameter
};

export const frozenStaffingStatusAndAffiliateWorkerTypeParameters: GenericPositionsParameters = {
  ...frozenStaffingStatusParameter,
  ...affiliateWorkerTypeParameter
};

export const allValidParametersWithFilledStaffingStatus: GenericPositionsParameters = {
  ...filledStaffingStatusParameter,
  ...employeeWorkerTypeParameter,
  ...validLastFunctionallyUpdatedParameter
};

export const allValidParametersWithOpenStaffingStatus: GenericPositionsParameters = {
  ...openStaffingStatusParameter,
  ...employeeWorkerTypeParameter,
  ...validLastFunctionallyUpdatedParameter
};

export const allValidParametersWithClosedStaffingStatus: GenericPositionsParameters = {
  ...closedStaffingStatusParameter,
  ...employeeWorkerTypeParameter,
  ...validLastFunctionallyUpdatedParameter
};

export const allValidParametersWithFrozenStaffingStatus: GenericPositionsParameters = {
  ...frozenStaffingStatusParameter,
  ...employeeWorkerTypeParameter,
  ...validLastFunctionallyUpdatedParameter
};