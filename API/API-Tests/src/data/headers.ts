import { randomUUID } from 'crypto';

export interface HeaderCredentials {
  clientId: string;
  clientSecret: string;
  token: string;
}

export const validClientId = process.env.CLIENT_ID || '';
export const validClientSecret = process.env.CLIENT_SECRET || '';
export const validProxyClientId = process.env.PROXY_CLIENT_ID || '';
export const validProxyClientSecret = process.env.PROXY_CLIENT_SECRET || '';

const regularCredentials: HeaderCredentials = {
  clientId: validClientId,
  clientSecret: validClientSecret,
  token: process.env.API_TOKEN || '',
};

const proxyCredentials: HeaderCredentials = {
  clientId: validProxyClientId,
  clientSecret: validProxyClientSecret,
  token: process.env.API_TOKEN || '',
};

export const invalidClientId = 'invalid-client-id';
export const invalidClientSecret = 'invalid-client-secret';
export const invalidToken = 'Bearer invalid-token';

function createHeaderFabric({
  clientId,
  clientSecret,
  token,
}: HeaderCredentials) {
  return {
    onlyClientIdHeader: { client_id: clientId },
    onlyClientSecretHeader: { client_secret: clientSecret },
    validClientIdAndClientSecretHeaders: {
      client_id: clientId,
      client_secret: clientSecret,
    },
    validClientSecretAndInvalidClientId: {
      client_id: invalidClientId,
      client_secret: clientSecret,
    },
    validHeadersExceptClientIdAndAuthorization: {
      ...{ client_id: invalidClientId, client_secret: clientSecret },
      Authorization: invalidToken,
    },
    validClientIdAndInvalidClientSecret: {
      client_id: clientId,
      client_secret: invalidClientSecret,
    },
    validHeadersExceptClientSecretAndAuthorization: {
      ...{ client_id: clientId, client_secret: invalidClientSecret },
      Authorization: invalidToken,
    },
    invalidClientIdAndClientSecretHeaders: {
      client_id: invalidClientId,
      client_secret: invalidClientSecret,
    },
    validHeadersExceptAuthorization: {
      ...{ client_id: clientId, client_secret: clientSecret },
      Authorization: invalidToken,
    },
    validHeadersWithoutCorrelationId: {
      client_id: clientId,
      client_secret: clientSecret,
      Authorization: `Bearer ${token}`,
    },
  };
}

export const regularHeaderSet = createHeaderFabric(regularCredentials);
export const proxyHeaderSet = createHeaderFabric(proxyCredentials);

export const getValidHeaders = ({
  includeAuth = false,
  regularClientHeaders = true,
  proxyHeaders = false,
  includeProxyAuth = false,
} = {}) => {
  let baseHeaders = {
    'x-correlation-id': `AUTO-${randomUUID()}`
  };

  if (regularClientHeaders) {
    baseHeaders = {
      ...baseHeaders,
      ...regularHeaderSet.validClientIdAndClientSecretHeaders
    };
  }

  if (includeAuth) {
    baseHeaders['Authorization'] = `Bearer ${process.env.API_TOKEN}`;
  }

  if (proxyHeaders) {
    baseHeaders = {
      ...baseHeaders,
      ...proxyHeaderSet.validClientIdAndClientSecretHeaders
    };

    if (includeProxyAuth) {
      baseHeaders['Authorization'] = `Bearer ${process.env.API_TOKEN}`;
    }
  }

  return baseHeaders;
};