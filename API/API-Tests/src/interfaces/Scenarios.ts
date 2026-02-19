import { AuthHeaders } from '@interfaces/Headers';

export interface BaseScenario {
  name: string;
  expectedStatus: number;
}

export interface HeaderScenario extends BaseScenario {
  headers: AuthHeaders;
  generateCorrelationId: boolean;
  expectedError: string;
}