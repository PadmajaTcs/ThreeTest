import { randomIntBetween } from 'https://jslib.k6.io/k6-utils/1.2.0/index.js';

export const baseUrl = __ENV.API_URL || 'https://sandbox.apis.who.int/hq/dev';
export const clientId = __ENV.CLIENT_ID;
export const clientSecret = __ENV.CLIENT_SECRET;
export const azureClientSecret = __ENV.AZURE_CLIENT_SECRET;
export const azureClientId = __ENV.AZURE_CLIENT_ID;
export const proxyClientSecret = __ENV.PROXY_CLIENT_SECRET;
export const proxyClientId = __ENV.PROXY_CLIENT_ID;
export const apiVersion = __ENV.API_VERSION;
export const correlationId = 'k6-test-'.concat(randomIntBetween(1000,9999));
export const scope = 'api://cafb21fa-ec17-4598-b7a1-23d7e3213305/.default';
