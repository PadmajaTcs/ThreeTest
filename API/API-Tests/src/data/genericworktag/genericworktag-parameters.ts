import { GenericWorkrtagParameters } from '@interfaces/GenericWorktag';
import { INVALID } from '@data/constant-messages';
import { pageAndPageSizeParameter } from '@data/parameters';

// XXX: null records
export enum TaggableTypes {
  SpendCategory = 'Spend Category',
  EmergencyGrade = 'Emergency Grade',
  ExpenseItem = 'Expense Item',
  FamilyMemberInstallation = 'Family Member Installation',
  MiscPayrollPaymentType = 'Misc Payroll Payment Type',
  RevenueCategory = 'Revenue Category',
  SalesItem = 'Sales Item',
  WHOThirdParty = 'WHO / Third Party',
  OvertimeType = 'Overtime Type',
  PayrollReason = 'Payroll Reason',
  GaragePremises = 'Garage Premises',
  LoanNumber = 'Loan Number',
  MinorSpendCategory = 'Minor Spend Category',
  GLAccountOverride = 'GL Account Override',
  Grant = 'Grant',
  CostCenter = 'Cost Center',
}

export enum WorktagTypes {
  EmergencyEvent = 'Emergency Event', // XXX: null records
  EmergencyGrade = 'Emergency Grade', // XXX: null records
  Events = 'Events', // XXX: null records
  ExpenseItem = 'Expense Item', 
  GaragePremises = 'Garage Premises', // XXX: null records
  GLAccountOverride = 'GL Account Override', // XXX: null records
  LoanNumber = 'Loan Number', // XXX: null records
  Location = 'Location', // XXX: null records
  MinorSpendCategory = 'Minor Spend Category', // XXX: null records
  OvertimeType = 'Overtime Type', // XXX: null records
  PayrollReason = 'Payroll Reason', // XXX: null records
  PurposeCode = 'Purpose Code', // XXX: null records
  RevenueCategory = 'Revenue Category',
  SpendCategory = 'Spend Category', 
  Grant = 'Grant', // XXX: null records
  SalesItem = 'Sales Item',
  UnitReference = 'Unit Reference', // XXX: null records
}

export function transformWorktagType(value: WorktagTypes): string {
  return value.toUpperCase().replace(/ /g, '_');
}

export const requiredParameters: GenericWorkrtagParameters = {
  worktagTypeId: [transformWorktagType(WorktagTypes.ExpenseItem)],
  implementation: 'new',
  ...pageAndPageSizeParameter,
};

export const expenseItemWorktagTypeIdParameter: GenericWorkrtagParameters = {
  ...requiredParameters,
};

export const revenueCategoryWorktagTypeIdParameter: GenericWorkrtagParameters = {
  ...requiredParameters,
  worktagTypeId: [transformWorktagType(WorktagTypes.RevenueCategory)],
};

export const spendCategoryWorktagTypeIdParameter: GenericWorkrtagParameters = {
  ...requiredParameters,
  worktagTypeId: [transformWorktagType(WorktagTypes.SpendCategory)],
};

export const salesItemWorktagTypeIdParameter: GenericWorkrtagParameters = {
  ...requiredParameters,
  worktagTypeId: [transformWorktagType(WorktagTypes.SalesItem)],
};

export const invalidTaggableTypeParameter: GenericWorkrtagParameters = {
  ...expenseItemWorktagTypeIdParameter,
  taggableTypeName: INVALID as any,
};

export const invalidTaggableTypeIdParameter: GenericWorkrtagParameters = {
  ...expenseItemWorktagTypeIdParameter,
  taggableTypeId: INVALID as any,
};

export const invalidWorktagTypeParameter: GenericWorkrtagParameters = {
  ...expenseItemWorktagTypeIdParameter,
  worktagTypeName: INVALID as any,
};

export const invalidWorktagTypeIdParameter: GenericWorkrtagParameters = {
  ...expenseItemWorktagTypeIdParameter,
  worktagTypeId: INVALID as any,
};
