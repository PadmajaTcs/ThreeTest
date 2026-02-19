import { WorkerParameters } from '@interfaces/WorkerData';
import { HttpStatusCode } from '@data/statusCodes';
import * as parameters from '@data/workerdata/workerdata-parameters';
import { BaseScenario } from '@interfaces/Scenarios';

interface WorkerParameterScenarios extends BaseScenario {
  id: string;
  parameters: WorkerParameters;
  expectedLeastLength?: number | null;
  errorMessageDetail?: string;
  expectedSchema?: any;
}

export const parameterScenarios: WorkerParameterScenarios[] = [
  {
    name: 'Response should contain one record if there is a valid "lastName" parameter',
    id: '99032',
    parameters: parameters.validLastNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "lastName" parameter',
    id: '99033',
    parameters: parameters.invalidLastNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "emailAddress" parameter',
    id: '99034',
    parameters: parameters.validEmailParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "emailAddress" parameter',
    id: '99035',
    parameters: parameters.invalidEmailParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for invalid "lastName" and "emailAddress" parameters',
    id: '99036',
    parameters: parameters.invalidLastNameAndEmailParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain record for valid "lastName" and "emailAddress" parameters',
    id: '99037',
    parameters: parameters.validLastNameAndEmailParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for combined valid "lastName" with invalid "emailAddress" parameters',
    id: '99039',
    parameters: parameters.invalidEmailAndValidLastNameParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should be empty for combined valid "emailAddress" with invalid "lastName" parameters',
    id: '99040',
    parameters: parameters.invalidLastNameAndValidEmailParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "fullName" parameter',
    id: '99797',
    parameters: parameters.validFullNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "fullName" parameter',
    id: '99798',
    parameters: parameters.invalidFullNameParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "departmentCode" parameter',
    id: '99799',
    parameters: parameters.validDepartmentCodeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "departmentCode" parameter',
    id: '99800',
    parameters: parameters.invalidDepartmentCodeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "jobProfileCompGrade" parameter',
    id: '99801',
    parameters: parameters.validJobProfileCompGradeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "jobProfileCompGrade" parameter',
    id: '99802',
    parameters: parameters.invalidJobProfileCompGradeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "staffNetworkId" parameter',
    id: '99803',
    parameters: parameters.validStaffNetworkIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "staffNetworkId" parameter',
    id: '99804',
    parameters: parameters.invalidStaffNetworkIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "employeeNumber" parameter',
    id: '99805',
    parameters: parameters.validEmployeeNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "employeeNumber" parameter',
    id: '99806',
    parameters: parameters.invalidEmployeeNumberParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "majorOfficeId" parameter',
    id: '99807',
    parameters: parameters.validMajorOfficeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "majorOfficeId" parameter',
    id: '99808',
    parameters: parameters.invalidMajorOfficeIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain one record if there is a valid "procurementAccess" parameter',
    id: '99809',
    parameters: parameters.validProcurementAccessParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should be empty for invalid "procurementAccess" parameter',
    id: '99810',
    parameters: parameters.invalidProcurementAccessParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response should contain at least 1 record when valid "sinceDailyData" parameters are specified',
    id: '107810',
    parameters: parameters.sinceDailyDataParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response should contain at least 1 record when valid "equalDailyData" parameters are specified',
    id: '107811',
    parameters: parameters.equalDailyDataParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const schemaScenarios: WorkerParameterScenarios[] = [
  {
    name: 'Response should match the expected schema for "workerType"="dependents" parameter',
    id: '99041',
    parameters: parameters.validLastNameAndDependentsTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerDependents',
  },
  {
    name: 'Response should match the expected schema for "workerType"="workers" parameter',
    id: '99042',
    parameters: parameters.validLastNameAndWorkerTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerWorkers',
  },
  {
    name: 'Response should match the expected schema for "workerType"="workerDetails" parameter',
    id: '99043',
    parameters: parameters.validLastNameAndWorkerDetailsTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerWorkerDetails',
  },
  {
    name: 'Response should match the expected schema for "workerType"="addresses" parameter',
    id: '99044',
    parameters: parameters.validLastNameAndAddressesTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerAddresses',
  },
  {
    name: 'Response should match the expected schema for "workerType"="phones" parameter',
    id: '99045',
    parameters: parameters.validLastNameAndPhonesTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerPhones',
  },
  {
    name: 'Response should match the expected schema for "workerType"="contracts" parameter',
    id: '99046',
    parameters: parameters.validLastNameAndContractsTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerContracts',
  },
  {
    name: 'Response should match the expected schema for "workerType"="positions" parameter',
    id: '111699',
    parameters: parameters.validLastNameAndPositionsTypeParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedSchema: 'WorkerPositions',
  },
];
