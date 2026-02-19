export type Environment = 'DEV' | 'SIT' | 'UAT';

export type EnvironmentValueMap<T> = Partial<Record<Environment, T>>;

export type EnvironmentScopedValue<T> = T | EnvironmentValueMap<T>;

const INPUT_ENVIRONMENT = (process.env.ENV ?? 'DEV').toUpperCase();

/**
 * The active environment used by tests.
 * If the provided ENV variable is invalid, it defaults to DEV.
 */
export const ACTIVE_ENVIRONMENT: Environment = (() => {
  const envs = ['DEV', 'SIT', 'UAT', 'PROD'] as const;
  if (envs.includes(INPUT_ENVIRONMENT as Environment)) {
    return INPUT_ENVIRONMENT as Environment;
  }
  console.warn(`[env-utils] Invalid ENV "${INPUT_ENVIRONMENT}", defaulting to DEV`);
  return 'DEV';
})();

/**
 * Checks whether a given value is an environment-specific value map.
 */
export function isEnvironmentValueMap<T>(value: unknown): value is EnvironmentValueMap<T> {
  if (typeof value !== 'object' || value === null || Array.isArray(value)) {return false;}
  const keys = Object.keys(value as object);
  return keys.length > 0 && keys.every(k => ['DEV', 'SIT', 'UAT'].includes(k));
}

/**
 * Returns the value corresponding to the active environment.
 * If the input is not environment-specific, it’s treated as common for all environments.
 */
export function pickForEnvironment<T>(input: EnvironmentScopedValue<T>,
  environment: Environment = ACTIVE_ENVIRONMENT): T | undefined {
  return isEnvironmentValueMap<T>(input) ? input[environment] : input;
}

/**
 * Returns a formatted Azure Test Plan test case ID (e.g. " @[12345]").
 */
export function testCaseId(id?: string): string {
  return id ? ` @[${id}]` : '';
}
