import Ajv, { ValidateFunction } from 'ajv';
import addFormats from 'ajv-formats';
import fs from 'fs';
import path from 'path';
import { ServiceRequestEndpoint } from '@data/serviceEndpoint';
import { API_DOCKS_DIRECTORY } from '@data/paths';

export class SchemaValidator {
  private static ajv = new Ajv({ allErrors: true });

  static {
    addFormats(this.ajv);
  }

  static loadSchema(definitionName: string): ValidateFunction {
    const schemaPath = path.join(`${API_DOCKS_DIRECTORY}/${ServiceRequestEndpoint.eapiBmsProxy}_schema.json`);
    if (!fs.existsSync(schemaPath)) {
      throw new Error(`JSON Schema file does not exist at path: ${schemaPath}`);
    }

    const jsonSchema = JSON.parse(fs.readFileSync(schemaPath, 'utf8'));
    const schema = jsonSchema.components['schemas'][definitionName];
    if (!schema) {
      throw new Error(`Definition ${definitionName} not found in schema`);
    }

    return this.ajv.compile(schema);
  }

  static validateResponse(response: any, definitionName: string): void {
    const validate = this.loadSchema(definitionName);
    if (!validate(response)) {
      const prettyJson = JSON.stringify(
        response, null, 2
      );
      const prettyError = JSON.stringify(
        validate.errors, null, 2
      );
      throw new Error(`Schema validation error: ${prettyError}\nJSON: ${prettyJson}`);
    }
  }
}
