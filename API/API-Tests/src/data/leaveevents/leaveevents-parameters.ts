import { LeaveEventsParameters } from '@interfaces/LeaveEvents';
import { FORMATED_DATES } from '@data/dates';
import { INVALID } from '@data/constant-messages';
import { pageAndPageSizeParameter } from '@data/parameters';

const validOgranization = 'CO-WHO';
const validMajorOfficeId = '101';
const validLeaveTypeId = 'Annual_Leave_Time_Off_Type';

enum LeaveType {
  TimeOff = 'time off',
  Absence = 'absence',
}

export const requiredParameters: LeaveEventsParameters = {
  organization: validOgranization,
  leaveType: LeaveType.TimeOff,
  implementation: 'new',
  ...pageAndPageSizeParameter,
};

export const validLastUpdatedDateParametersSet: LeaveEventsParameters = {
  ...requiredParameters,
  lastUpdated: FORMATED_DATES.julyFirst2024Short,
};

export const invalidLastUpdatedDateParametersSet: LeaveEventsParameters = {
  ...requiredParameters,
  lastUpdated: FORMATED_DATES.invalidDateTime,
};

export const timeOffLeaveTypeParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
};

export const absenceLeaveTypeParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  leaveType: LeaveType.Absence,
};

export const invalidLeaveTypeParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  leaveType: INVALID as any,
};

export const validApprovalDateParameter: LeaveEventsParameters = {
  ...requiredParameters,
  approvalDate: FORMATED_DATES.juneFirst2024Short,
};

export const invalidApprovalDateParameter: LeaveEventsParameters = {
  ...requiredParameters,
  approvalDate: FORMATED_DATES.invalidDateTime,
};

export const invalidOgranizationParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  organization: INVALID,
};

export const validOgranizationAndStartDateWithEndDateParameters: LeaveEventsParameters = {
  ...requiredParameters,
  startDate: FORMATED_DATES.startOf2024June,
  endDate: FORMATED_DATES.twentiethOf2024June ,
};

export const nonExistingStartDateParameter: LeaveEventsParameters = {
  ...validOgranizationAndStartDateWithEndDateParameters,
  startDate: INVALID,
};

export const nonExistingEndDateParameter: LeaveEventsParameters = {
  ...validOgranizationAndStartDateWithEndDateParameters,
  endDate: INVALID,
};

export const startDateAndEndDateInPastParameters: LeaveEventsParameters = {
  ...requiredParameters,
  startDate: FORMATED_DATES.startOf2022Numeric,
  endDate: FORMATED_DATES.startOf2022Numeric,
};

export const startDateAndEndDateInFutureParameters: LeaveEventsParameters = {
  ...requiredParameters,
  startDate: FORMATED_DATES.startInTwoYearsNumeric,
  endDate: FORMATED_DATES.startInTwoYearsNumeric,
};

export const startDateAndEndDateInMonthParameters: LeaveEventsParameters = {
  ...requiredParameters,
  startDate: FORMATED_DATES.todayNumeric,
  endDate: FORMATED_DATES.todayPlusOneMonth,
};

export const validMajorOfficeIdParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  majorOfficeId: [validMajorOfficeId],
};

export const invalidMajorOfficeIdParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  majorOfficeId: [INVALID] as any,
};

export const validLeaveTypeIdParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  leaveTypeId: [validLeaveTypeId],
};

export const invalidLeaveTypeIdParameter: LeaveEventsParameters = {
  ...validLastUpdatedDateParametersSet,
  leaveTypeId: [INVALID] as any,
};