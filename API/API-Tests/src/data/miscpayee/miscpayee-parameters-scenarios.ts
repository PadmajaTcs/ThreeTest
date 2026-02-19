import { BaseScenario } from '@interfaces/Scenarios';
import { MiscPayeeParameters } from '@interfaces/MiscPayee';
import * as parameters from '@data/miscpayee/miscpayee-parameters';
import { HttpStatusCode } from '../statusCodes';
import { INTERNAL_SERVER_ERROR } from '../constant-messages';

interface MiscPayeeParameterScenarios extends BaseScenario {
  id: string;
  parameters: MiscPayeeParameters;
  expectedLeastLength?: number | null;
  errorType?: string;
}

export const parameterScenarios: MiscPayeeParameterScenarios[] = [
  {
    name: 'Response has at least 1 record when no parameters are specified',
    id: '98459',
    parameters: {},
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "lastFunctionallyUpdated" parameter is specified',
    id: '98460',
    parameters: parameters.validLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "miscellaneousPayeeID" parameter is specified',
    id: '98462',
    parameters: parameters.validMiscellaneousPayeeIDParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "miscellaneousPayeeCategoryID"="Research_Participant" parameter',
    id: '98464',
    parameters: parameters.validResearchParticipantCategoryParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record for "miscellaneousPayeeCategoryID"="Guest_Speaker" parameter',
    id: '98465',
    parameters: parameters.validGuestSpeakerCategoryParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
  {
    name: 'Response has at least 1 record when valid "countryCode" parameter is specified',
    id: '98467',
    parameters: parameters.validCountryCodeParameter,
    expectedStatus: HttpStatusCode.OK,
    expectedLeastLength: 1,
  },
];

export const errorParameterScenarios: MiscPayeeParameterScenarios[] = [
  {
    name: 'When "lastFunctionallyUpdated" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98461',
    parameters: parameters.invalidLastFunctionallyUpdatedParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "miscellaneousPayeeID" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98463',
    parameters: parameters.invalidMiscellaneousPayeeIDParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "miscellaneousPayeeCategoryID" parameter is invalid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98466',
    parameters: parameters.invalidMiscellaneousPayeeCategoryIDParameter,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
  {
    name: 'When "miscellaneousPayeeCategoryID" is invalid and "countryCode" is valid, then returns "INTERNAL_SERVER_ERROR"',
    id: '98468',
    parameters: parameters.invalidMiscellaneousPayeeCategoryIDAndValidCountryCodeParameters,
    expectedStatus: HttpStatusCode.InternalServerError,
    errorType: INTERNAL_SERVER_ERROR,
  },
];