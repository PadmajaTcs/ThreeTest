import { WorkerParameters } from '@interfaces/WorkerData';
import { INVALID } from '@data/constant-messages';
import { FORMATED_DATES } from '@data/dates';
import { pageAndPageSizeParameter } from '@data/parameters';

const validLastName = 'CARTON';
const validEmail = 'cartonj@who.int';
const invalidEmail = 'example@gmail.com';
const validFullName = `Jerome Noel ${validLastName}`;
const validDepartmentCode = 'HQ/BMS';
const validProfileCompGrade = 'P4';
const validStaffNetworkId = 'cartonj';
const validEmployeeNumber = 'S202266';
const validMajorOfficeId = '101';
const validProcurementAccess = '0';

export const hidenValue = '***';

export enum WorkerData {
  FullData = 'fullData',
  DailyData = 'dailyData',
}

export enum WorkerType {
  WorkerDetails = 'workerdetails',
  Workers = 'workers',
  Addresses = 'addresses',
  Phones = 'phones',
  Contracts = 'contracts',
  Positions = 'positions',
  Dependents = 'dependents',
}

export enum equalOrSinceFlag {
  Since = 'since',
  Equal = 'equal',
}

export const requiredParameters = {
  workerData: WorkerData.FullData,
  workerType: WorkerType.WorkerDetails,
  ...pageAndPageSizeParameter,
} as WorkerParameters;

export const dailyDataParameters = {
  workerData: WorkerData.DailyData,
  workerType: WorkerType.WorkerDetails,
  lastUpdateDate: FORMATED_DATES.startOf2024DecShort,
  ...pageAndPageSizeParameter,
} as WorkerParameters;

export const workerDetailsWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
};

export const invalidWorkerDataParameter: WorkerParameters = {
  ...requiredParameters,
  workerData: INVALID as any,
};

export const validLastNameParameter: WorkerParameters = {
  ...requiredParameters,
  lastName: validLastName,
};

export const validEmailParameter: WorkerParameters = {
  ...requiredParameters,
  emailAddress: validEmail,
};

export const invalidLastNameParameter: WorkerParameters = {
  ...requiredParameters,
  lastName: INVALID,
};

export const invalidEmailParameter: WorkerParameters = {
  ...requiredParameters,
  emailAddress: invalidEmail,
};

export const validFullNameParameter: WorkerParameters = {
  ...requiredParameters,
  fullName: validFullName,
};

export const invalidFullNameParameter: WorkerParameters = {
  ...requiredParameters,
  fullName: INVALID,
};

export const validDepartmentCodeParameter: WorkerParameters = {
  ...requiredParameters,
  departmentCode: validDepartmentCode,
};

export const invalidDepartmentCodeParameter: WorkerParameters = {
  ...requiredParameters,
  departmentCode: INVALID,
};

export const validJobProfileCompGradeParameter: WorkerParameters = {
  ...requiredParameters,
  jobProfileCompGrade: validProfileCompGrade,
};

export const invalidJobProfileCompGradeParameter: WorkerParameters = {
  ...requiredParameters,
  jobProfileCompGrade: INVALID,
};

export const validStaffNetworkIdParameter: WorkerParameters = {
  ...requiredParameters,
  staffNetworkId: validStaffNetworkId,
};

export const invalidStaffNetworkIdParameter: WorkerParameters = {
  ...requiredParameters,
  staffNetworkId: INVALID,
};

export const validEmployeeNumberParameter: WorkerParameters = {
  ...requiredParameters,
  employeeNumber: validEmployeeNumber,
};

export const invalidEmployeeNumberParameter: WorkerParameters = {
  ...requiredParameters,
  employeeNumber: INVALID,
};

export const validMajorOfficeIdParameter: WorkerParameters = {
  ...requiredParameters,
  majorOfficeId: validMajorOfficeId,
};

export const invalidMajorOfficeIdParameter: WorkerParameters = {
  ...requiredParameters,
  majorOfficeId: INVALID,
};

export const validProcurementAccessParameter: WorkerParameters = {
  ...requiredParameters,
  procurementAccess: validProcurementAccess,
};

export const invalidProcurementAccessParameter: WorkerParameters = {
  ...requiredParameters,
  procurementAccess: INVALID,
};

export const invalidLastNameAndEmailParameters: WorkerParameters = {
  ...invalidLastNameParameter,
  ...invalidEmailParameter
};

export const validLastNameAndEmailParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...validEmailParameter,
};

export const invalidEmailAndValidLastNameParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...invalidEmailParameter,
};

export const invalidLastNameAndValidEmailParameters: WorkerParameters = {
  ...invalidLastNameParameter,
  ...validEmailParameter,
};

export const workersWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Workers,
};

export const addressesWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Addresses,
};

export const phonesWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Phones,
};

export const contractsWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Contracts,
};

export const positionsWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Positions,
};

export const dependentsWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: WorkerType.Dependents,
};

export const invalidWorkerTypeParameter: WorkerParameters = {
  ...requiredParameters,
  workerType: INVALID as any,
};

export const validLastNameAndWorkerTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...workersWorkerTypeParameter,
};

export const invalidLastNameAndWorkerTypeParameters: WorkerParameters = {
  ...invalidLastNameParameter,
  ...workersWorkerTypeParameter,
};

export const validEmailAndWorkerTypeParameters: WorkerParameters = {
  ...validEmailParameter,
  ...workersWorkerTypeParameter,
};

export const invalidEmailAndWorkerTypeParameters: WorkerParameters = {
  ...invalidEmailParameter,
  ...workersWorkerTypeParameter,
};

export const invalidLastNameValidEmailAndWorkerTypeParameters: WorkerParameters = {
  ...invalidLastNameAndValidEmailParameters,
  ...workersWorkerTypeParameter,
};

export const invalidEmailValidLastNameAndWorkerTypeParameters: WorkerParameters = {
  ...invalidEmailAndValidLastNameParameters,
  ...workersWorkerTypeParameter,
};

export const invalidEmailAndLastNameWithWorkerTypeParameters: WorkerParameters = {
  ...invalidLastNameParameter,
  ...invalidEmailParameter,
  ...workersWorkerTypeParameter,
};

export const validEmailAndLastNameWithWorkerTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...validEmailParameter,
  ...workersWorkerTypeParameter,
};

export const validLastNameAndWorkerDetailsTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...workerDetailsWorkerTypeParameter,
};

export const validLastNameAndAddressesTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...addressesWorkerTypeParameter,
};

export const validLastNameAndPhonesTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...phonesWorkerTypeParameter,
};

export const validLastNameAndContractsTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...contractsWorkerTypeParameter,
};

export const validLastNameAndPositionsTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...positionsWorkerTypeParameter,
};

export const validLastNameAndDependentsTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...dependentsWorkerTypeParameter,
};

export const validLastNameAndInvalidTypeParameters: WorkerParameters = {
  ...validLastNameParameter,
  ...invalidWorkerTypeParameter,
};

export const sinceDailyDataParameters: WorkerParameters = {
  ...dailyDataParameters,
  equalOrSinceFlag: equalOrSinceFlag.Since,
};

export const equalDailyDataParameters: WorkerParameters = {
  ...dailyDataParameters,
  equalOrSinceFlag: equalOrSinceFlag.Equal,
  lastUpdateDate: FORMATED_DATES.junuaryFirst2025Short,
};

export const validParameters: WorkerParameters = {
  ...workerDetailsWorkerTypeParameter,
  ...validLastNameParameter,
  ...validEmailParameter,
  ...validFullNameParameter,
  ...validDepartmentCodeParameter,
  ...validJobProfileCompGradeParameter,
  ...validStaffNetworkIdParameter,
  ...validEmployeeNumberParameter,
  ...validMajorOfficeIdParameter,
  ...validProcurementAccessParameter,
};