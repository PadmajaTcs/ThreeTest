import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, INTERNAL_SERVER_ERROR } from '@data/constant-messages';
import * as parameters from '@data/locations/locations-parameters';
import { BaseScenario } from '@interfaces/Scenarios';
import { LocationsParameters } from '@interfaces/Locations';

interface LocationsParameterScenarios extends BaseScenario {
  id: string;
  parameters: LocationsParameters;
  expectedLeastLength?: number | null;
  errorType?: string;
}

export const parameterScenarios: LocationsParameterScenarios[] = [
  {
    name: 'Response has at least 1 record for "locationUsage"="Business Asset" parameter',
    id: '98576',
    parameters: parameters.businessAssetLocationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "locationUsage"="Business Site" parameter',
    id: '98577',
    parameters: parameters.businessSiteLocationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "locationUsage"="Job Posting" parameter',
    id: '96090',
    parameters: parameters.jobPostingLocationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "locationUsage"="Ship-To" parameter',
    id: '96087',
    parameters: parameters.shipToLocationParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: LocationsParameterScenarios[] = [
  {
    name: 'When all parameters are missing, then returns "INTERNAL_SERVER_ERROR"',
    id: '98580',
    parameters: {},
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "locationUsage" is invalid, then returns "BAD_REQUEST"',
    id: '98581',
    parameters: parameters.invalidLocationParameter,
    expectedStatus: HttpStatusCode.BadRequest,
    errorType: BAD_REQUEST,
  },
];