import { EnvironmentScopedValue } from '@utils/env-utils';

export type SecurityEndpointDef = {
  endpointPath: string;
  scenarioIds: EnvironmentScopedValue<string[]>;
  missingCorrelationIdScenarioId: EnvironmentScopedValue<string>;
  redirectScenarioId: EnvironmentScopedValue<string>;
  queryParameters?: Record<string, string>;
};