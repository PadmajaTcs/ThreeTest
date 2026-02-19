import { BaseScenario } from '@interfaces/Scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR, INVALID_DATE_FORMAT } from '@data/constant-messages';
import * as parameters from '@data/organization/organization-parameters';
import { OrganizationParameters } from '@interfaces/Organization';


interface OrganizationParameterScenarios extends BaseScenario {
  id: string;
  parameters: OrganizationParameters;
  expectedLeastLength?: number;
  errorType?: string;
}

export const parameterScenarios: OrganizationParameterScenarios[] = [
  {
    name: 'Response should have 0 records if no parameter is specified',
    id: '100687',
    parameters: parameters.paginationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "source"="full" parameter is specified',
    id: '100688',
    parameters: parameters.validFullSourceParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "region" parameter is specified',
    id: '100689',
    parameters: parameters.validRegionParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "region" parameter is specified',
    id: '100690',
    parameters: parameters.invalidRegionParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "orgName" parameter is specified',
    id: '111679',
    parameters: parameters.validOrgNameParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "orgName" parameter is specified',
    id: '111680',
    parameters: parameters.invalidOrgNameParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "orgType" parameter is specified',
    id: '111677',
    parameters: parameters.validOrgTypeParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "orgType" parameter is specified',
    id: '111678',
    parameters: parameters.invalidOrgTypeParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "companyName" parameter is specified',
    id: '111676',
    parameters: parameters.validCompanyParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "companyName" parameter is specified',
    id: '100691',
    parameters: parameters.invalidCompanyParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "staffModel" parameter is specified',
    id: '100692',
    parameters: parameters.validStaffModelParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "staffModel" parameter is specified',
    id: '100693',
    parameters: parameters.invalidStaffModelParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "orgPath" parameter is specified',
    id: '100696',
    parameters: parameters.validOrgPathParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "orgPath" parameter is specified',
    id: '100697',
    parameters: parameters.invalidOrgPathParametersSet,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  },
  {
    name: 'Response has at least 1 record when valid "effectiveDate" parameter is specified',
    id: '111681',
    parameters: parameters.validEffectiveDateParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'No records returned when invalid "staffModel" and valid "region" parameters are specified',
    id: '100698',
    parameters: parameters.invalidStaffModelAndValidRegionParameters,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 0,
  }
];

export const errorParameterScenarios: OrganizationParameterScenarios[] = [
  {
    name: 'When "source" parameter is invalid, then returns "BAD_REQUEST"',
    id: '100701',
    parameters: parameters.invalidSourceParametersSet,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
  {
    name: 'When "lastFunctionallyUpdated" parameter is non existing date, then returns "INTERNAL_SERVER_ERROR"',
    id: '111675',
    parameters: parameters.invalidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "effectiveDate" parameter is non existing date, then returns "INVALID_DATE_FORMAT"',
    id: '111682',
    parameters: parameters.invalidEffectiveDateParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INVALID_DATE_FORMAT,
  },
];