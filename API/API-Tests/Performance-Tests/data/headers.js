import { clientId, clientSecret, correlationId, proxyClientId, proxyClientSecret } from '../config.js';

export const allValidHeaders = {
  'x-correlation-id': correlationId,
  client_id: clientId,
  client_secret: clientSecret
};

export const allValidProxyHeaders = {
  'x-correlation-id': correlationId,
  client_id: proxyClientId,
  client_secret: proxyClientSecret,
  'Content-Type': 'application/json',
};