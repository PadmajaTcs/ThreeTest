import { PHASE_2, PHASE_3, PHASE_3_1 } from '@data/constant-messages';
import { ServiceResponseEndpoint } from '@data/serviceEndpoint';

export function getExpectedEnvironment(): string {
  const envMapping = {
    dev: 'dev',
    sit: 'sit',
    uat: 'uat',
  };

  const apiUrl = `${process.env.API_URL}`;
  return Object.keys(envMapping).find((env) => apiUrl.includes(env)) || 'pro';
}

export function getExpectedPhase(apiName?: string): RegExp {
  const phaseMapping = {
    'v2': PHASE_2,
    'v3': PHASE_3,
    'v3.1': PHASE_3_1,
  };

  if (
    apiName === ServiceResponseEndpoint.eapiBmsWd
  ) {
    return phaseMapping['v3.1'];
  }

  return phaseMapping[`${process.env.API_VERSION}`] || PHASE_3;
}
