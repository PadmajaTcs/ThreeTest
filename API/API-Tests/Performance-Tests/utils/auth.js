import http from 'k6/http';
import urlencode from 'https://jslib.k6.io/form-urlencoded/3.0.0/index.js';
import { scope, azureClientId, azureClientSecret } from '../config.js';

export function authenticateUsingAzure() {
  const formData = urlencode({
    grant_type: 'client_credentials',
    client_id: azureClientId,
    client_secret: azureClientSecret,
    scope: scope
  });

  const response = http.post(
    'https://login.microsoftonline.com/f610c0b7-bd24-4b39-810b-3dc280afb590/oauth2/v2.0/token', formData, {
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      }
    }
  );

  const responseJson = response.json();
  return responseJson.access_token;
}