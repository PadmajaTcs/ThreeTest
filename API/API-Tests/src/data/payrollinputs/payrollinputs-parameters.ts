import { FORMATED_DATES } from '@data/dates';
import { INVALID } from '../constant-messages';
import { PayrollInputsParameters } from '@interfaces/Payrollinputs';

const PIID = 'PAYROLL_INPUT-6-11002';
const EMPLOYEE_ID = 'S207958';
const DEDUCTION_CODE = 'SGLR1';
const EARNING_CODE = 'AOP';

export const validPiIdParameter: PayrollInputsParameters = {
  piid: [PIID],
};

export const invalidPiIdParameter: PayrollInputsParameters = {
  piid: [INVALID],
};

export const validEmployeeIdParameter: PayrollInputsParameters = {
  employeeId: EMPLOYEE_ID,
};

export const invalidEmployeeIdParameter: PayrollInputsParameters = {
  employeeId: INVALID,
};

export const validDeductionParameter: PayrollInputsParameters = {
  deduction: DEDUCTION_CODE,
};

export const invalidDeductionParameter: PayrollInputsParameters = {
  deduction: INVALID,
};

export const validEarningParameter: PayrollInputsParameters = {
  earning: EARNING_CODE,
};

export const invalidEarningParameter: PayrollInputsParameters = {
  earning: INVALID,
};

export const validStartDateParameter: PayrollInputsParameters = {
  startDate: FORMATED_DATES.startOf2023Short,
};

export const invalidStartDateParameter: PayrollInputsParameters = {
  startDate: FORMATED_DATES.nonExistingDate,
};

export const validEndDateParameter: PayrollInputsParameters = {
  endDate: FORMATED_DATES.startOf2024Short,
};

export const invalidEndDateParameter: PayrollInputsParameters = {
  endDate: FORMATED_DATES.nonExistingDate,
};

export const invalidAsOfEffectiveDateParameter: PayrollInputsParameters = {
  asOfEffectiveDate: FORMATED_DATES.nonExistingDate,
};

export const invalidAsOfEntryDatetimeParameter: PayrollInputsParameters = {
  asOfEntryDatetime: FORMATED_DATES.nonExistingDate,
};

export const validAsOfEffectiveDateParameter: PayrollInputsParameters = {
  asOfEffectiveDate: FORMATED_DATES.todayMatcher,
};

export const validAsOfEntryDatetimeParameter: PayrollInputsParameters = {
  asOfEffectiveDate: FORMATED_DATES.todayMatcher,
};

export const openEndedTrueParameter: PayrollInputsParameters = {
  openEnded: true,
};

export const invalidEarningAndValidPiIdParameters: PayrollInputsParameters = {
  ...invalidEarningParameter,
  ...validPiIdParameter
};

export const invalidDeductionAndValidEmployeeIdParameters: PayrollInputsParameters = {
  ...invalidDeductionParameter,
  ...validEmployeeIdParameter
};