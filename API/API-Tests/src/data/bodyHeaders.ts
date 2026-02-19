import { randomUUID } from 'crypto';
import { BodyHeaders } from '@interfaces/Headers';
import {
  invalidClientId,
  invalidClientSecret,
  validProxyClientId,
  validProxyClientSecret,
} from '@data/headers';

export const createBodyHeaders = (
  clientId: string,
  clientSecret: string,
  correlationId: string,
  clientName: string
): BodyHeaders => ({
  client_id: clientId,
  client_secret: clientSecret,
  correlationid: correlationId,
  client_name: clientName,
});

export const validClientName = 'Mulesoft-NTTDATA-TestApplication';

export const allInvalidBodyHeaders = createBodyHeaders(
  `${validProxyClientId}`,
  invalidClientSecret,
  '',
  validClientName
);
export const invalidClientIdAndSecretEmptyCorrelation = createBodyHeaders(
  invalidClientId,
  invalidClientSecret,
  '',
  validClientName
);
export const invalidClientIdValidSecretEmptyCorrelation = createBodyHeaders(
  invalidClientId,
  `${validProxyClientSecret}`,
  '',
  validClientName
);
export const validClientIdInvalidSecretEmptyCorrelation = createBodyHeaders(
  `${validProxyClientId}`,
  invalidClientSecret,
  '',
  validClientName
);
export const validClientIdAndSecretEmptyCorrelation = createBodyHeaders(
  `${validProxyClientId}`,
  `${validProxyClientSecret}`,
  '',
  validClientName
);

export const getValidBodyHeaders = () => {
  return {
    ...validClientIdAndSecretEmptyCorrelation,
    correlationid: randomUUID()
  };
};