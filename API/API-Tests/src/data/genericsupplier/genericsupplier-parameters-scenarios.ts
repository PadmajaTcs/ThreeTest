import { BaseScenario } from '@interfaces/Scenarios';
import { GenericSupplierParameters } from '@interfaces/GenericSupplier';
import * as parameters from '@data/genericsupplier/genericsupplier-parameters';
import { HttpStatusCode } from '../statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '../constant-messages';

interface GenericSupplierParameterScenarios extends BaseScenario {
  id: string;
  parameters: GenericSupplierParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: GenericSupplierParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when valid "supplierGroupId" parameter is specified',
    id: '98829',
    parameters: parameters.validSupplierGroupIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "countryId" parameter is specified',
    id: '98831',
    parameters: parameters.validCountryIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "supplierCategoryId" parameter is specified',
    id: '98833',
    parameters: parameters.validSupplierCategoryIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "supplierId" parameter is specified',
    id: '98835',
    parameters: parameters.validSupplierIdParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: GenericSupplierParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "BAD_REQUEST"',
    id: '98827',
    parameters: {} as any,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is invalid, then returns "BAD_REQUEST"',
    id: '98828',
    parameters: parameters.invalidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "supplierGroupId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98830',
    parameters: parameters.invalidSupplierGroupIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "countryId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98832',
    parameters: parameters.invalidCountryIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "supplierCategoryId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98834',
    parameters: parameters.invalidSupplierCategoryIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "supplierId" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98836',
    parameters: parameters.invalidSupplierIdParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "supplierId" is invalid and "supplierGroupId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98837',
    parameters: parameters.invalidSupplierIdAndValidSupplierGroupIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "supplierCategoryId" is invalid and "countryId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98838',
    parameters: parameters.invalidSupplierCategoryIdAndValidCountryIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "supplierGroupId" is invalid and "supplierCategoryId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98839',
    parameters: parameters.invalidSupplierGroupIdAndValidSupplierCategoryIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "countryId" is invalid and "supplierId" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98840',
    parameters: parameters.invalidCountryIdAndValidSupplierIdParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];