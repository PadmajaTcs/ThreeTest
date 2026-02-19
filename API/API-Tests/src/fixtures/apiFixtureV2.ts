import { expect as baseExpect } from '@playwright/test';
import { SchemaValidator } from '@utils/schema-validator-v2';

const expect = baseExpect.extend({
  toMatchSchema<T>(json: T | T[], schemaName: string) {
    try {
      SchemaValidator.validateResponse(json, schemaName);
      return {
        message: () => 'Schema validation passed',
        pass: true,
      };
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : String(error);
      return {
        message: () => `toMatchSchema() assertion failed:\n${errorMessage}`,
        pass: false,
      };
    }
  },
});

export { expect };
export { test } from './baseApiFixture';
