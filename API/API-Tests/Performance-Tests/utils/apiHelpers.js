import { clientId, clientSecret } from '../config.js';

export function createPayload(apiInfo) {
  return {
    credentials: {
      client_id: clientId,
      client_secret: clientSecret,
      client_name: 'Mulesoft-NTTDATA-TestApplication',
    },
    api: Object.assign(
      {}, apiInfo, {
        correlationid: ''
      }
    )
  };
}
