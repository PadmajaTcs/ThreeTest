import _ from 'lodash';
import { regularHeaderSet, invalidToken } from '@data/headers';
import {
  INVALID_CLIENT_ID_OR_SECRET,
  INVALID_CLIENT,
  INVALID_TOKEN,
  JWT_TOKEN_REQUIRED,
  AUTH_DENIED,
} from '@data/constant-messages';
import { HttpStatusCode } from '@data/statusCodes';
import { HeaderScenario } from '@interfaces/Scenarios';
import * as tokens from './jwt-forge';

const createHeaderScenario = (
  name: string,
  headers: Record<string, string>,
  generateCorrelationId: boolean,
  expectedStatus: HttpStatusCode,
  expectedError: string
): HeaderScenario => ({
  name,
  headers,
  generateCorrelationId,
  expectedStatus,
  expectedError,
});

export const getHeaderScenariosIncludingAuth = (): HeaderScenario[] => {
  return [
    createHeaderScenario(
      `When only 'Authorization' is present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      { Authorization: `Bearer ${process.env.API_TOKEN}` },
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'x-correlation-id' and 'Authorization' are present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      { Authorization: `Bearer ${process.env.API_TOKEN}` },
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_secret' and 'Authorization' are present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.onlyClientSecretHeader,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_id' header is missing, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.onlyClientSecretHeader,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_id' and 'Authorization' are present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.onlyClientIdHeader,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_secret' header is missing, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.onlyClientIdHeader,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'Authorization' and 'x-correlation-id' headers are missing, then returns ${JWT_TOKEN_REQUIRED}`,
      _.cloneDeep(regularHeaderSet.validClientIdAndClientSecretHeaders),
      false,
      HttpStatusCode.BadRequest,
      JWT_TOKEN_REQUIRED
    ),
    createHeaderScenario(
      `When 'Authorization' header is missing, then returns ${JWT_TOKEN_REQUIRED}`,
      _.cloneDeep(regularHeaderSet.validClientIdAndClientSecretHeaders),
      true,
      HttpStatusCode.BadRequest,
      JWT_TOKEN_REQUIRED
    ),
    createHeaderScenario(
      `When 'client_id', 'client_secret' and 'Authorization' headers are invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.invalidClientIdAndClientSecretHeaders,
        Authorization: invalidToken
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_secret' and 'Authorization' headers are invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.validHeadersExceptClientSecretAndAuthorization),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_secret' and 'client_id' headers are invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.invalidClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_secret' header is invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndInvalidClientSecret,
        Authorization: `Bearer ${process.env.API_TOKEN}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_id' and 'Authorization' headers are invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.validHeadersExceptClientIdAndAuthorization),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'client_id' header is invalid, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep({
        ...regularHeaderSet.validClientSecretAndInvalidClientId,
        Authorization: `Bearer ${process.env.API_TOKEN!}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When 'Authorization' header is invalid, then returns ${INVALID_TOKEN}`,
      _.cloneDeep(regularHeaderSet.validHeadersExceptAuthorization),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
    createHeaderScenario(
      'Should reject JWT tokens with alg:none',
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${tokens.noneSignatureJWT}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
    createHeaderScenario(
      'Should reject JWT tokens with invalid signature',
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${tokens.fakeSignatureJWT}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
    createHeaderScenario(
      'Should reject JWT tokens with Key Confusion',
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${tokens.forgedAlgorithmJWT}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
    createHeaderScenario(
      'Should reject JWT tokens with key injection in header',
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${tokens.forgedJWTwithJKU}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
    createHeaderScenario(
      'Should reject JWT tokens with null signature',
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndClientSecretHeaders,
        Authorization: `Bearer ${tokens.nullSignatureJWT}`,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_TOKEN
    ),
  ];
};

export const getHeaderScenariosExcludingAuth = (): HeaderScenario[] => {
  return [
    createHeaderScenario(
      `When all headers are missing, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      {},
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'x-correlation-id' is present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      {},
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_secret' is present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.onlyClientSecretHeader),
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_secret' and 'x-correlation-id' are present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.onlyClientSecretHeader),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_id' is present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.onlyClientIdHeader),
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
    createHeaderScenario(
      `When only 'client_id' and 'x-correlation-id' are present, then returns ${INVALID_CLIENT_ID_OR_SECRET}`,
      _.cloneDeep(regularHeaderSet.onlyClientIdHeader),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT_ID_OR_SECRET
    ),
  ];
};

export const getHeaderScenariosExcludingAuthOld = (): HeaderScenario[] => {
  return [
    createHeaderScenario(
      `When all headers are missing, then returns ${AUTH_DENIED}`,
      {},
      false,
      HttpStatusCode.Unauthorized,
      AUTH_DENIED
    ),
    createHeaderScenario(
      `When only 'x-correlation-id' is present, then returns ${AUTH_DENIED}`,
      {},
      true,
      HttpStatusCode.Unauthorized,
      AUTH_DENIED
    ),
    createHeaderScenario(
      `When only 'client_secret' is present, then returns ${AUTH_DENIED}`,
      _.cloneDeep(regularHeaderSet.onlyClientSecretHeader),
      false,
      HttpStatusCode.Unauthorized,
      AUTH_DENIED
    ),
    createHeaderScenario(
      `When only 'client_secret' and 'x-correlation-id' are present, then returns ${AUTH_DENIED}`,
      _.cloneDeep(regularHeaderSet.onlyClientSecretHeader),
      true,
      HttpStatusCode.Unauthorized,
      AUTH_DENIED
    ),
    createHeaderScenario(
      `When only 'client_id' is present, then returns ${INVALID_CLIENT}`,
      _.cloneDeep(regularHeaderSet.onlyClientIdHeader),
      false,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT
    ),
    createHeaderScenario(
      `When only 'client_id' and 'x-correlation-id' are present, then returns ${INVALID_CLIENT}`,
      _.cloneDeep(regularHeaderSet.onlyClientIdHeader),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT
    ),
  ];
};

export const getSimpleInvalidHeaderScenarios = (): HeaderScenario[] => {
  return [
    createHeaderScenario(
      `When 'client_id' and 'client_secret' headers are invalid, then returns ${INVALID_CLIENT}`,
      _.cloneDeep({
        ...regularHeaderSet.invalidClientIdAndClientSecretHeaders,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT
    ),
    createHeaderScenario(
      `When 'client_secret' header is invalid, then returns ${INVALID_CLIENT}`,
      _.cloneDeep({
        ...regularHeaderSet.validClientIdAndInvalidClientSecret,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT
    ),
    createHeaderScenario(
      `When 'client_id' header is invalid, then returns ${INVALID_CLIENT}`,
      _.cloneDeep({
        ...regularHeaderSet.validClientSecretAndInvalidClientId,
      }),
      true,
      HttpStatusCode.Unauthorized,
      INVALID_CLIENT
    ),
  ];
};

export const getCompleteHeaderAuthScenarios = (): HeaderScenario[] => {
  const scenariosWithAuth = getHeaderScenariosIncludingAuth();
  const scenariosWithoutAuth = getHeaderScenariosExcludingAuth();

  return scenariosWithAuth.concat(scenariosWithoutAuth);
};

export const getSimpleHeaderScenarios = (): HeaderScenario[] => {
  const scenariosWithoutAuth = getHeaderScenariosExcludingAuth();
  const simpleScenariosWithInvalidHeader = getSimpleInvalidHeaderScenarios();

  return scenariosWithoutAuth.concat(simpleScenariosWithInvalidHeader);
};

export const getSimpleHeaderScenariosOld = (): HeaderScenario[] => {
  const scenariosWithoutAuth = getHeaderScenariosExcludingAuthOld();
  const simpleScenariosWithInvalidHeader = getSimpleInvalidHeaderScenarios();

  return scenariosWithoutAuth.concat(simpleScenariosWithInvalidHeader);
};