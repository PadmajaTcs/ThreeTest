import SwaggerParser from '@apidevtools/swagger-parser';
import fs from 'fs';
import path from 'path';
import { API_DOCKS_DIRECTORY } from '@data/paths';

interface Schema {
  type?: string | string[];
  properties?: { [key: string]: Schema };
  required?: string[];
  nullable?: boolean;
  items?: Schema;
  additionalProperties?: boolean;
  [key: string]: any;
}

export class OpenApiToJsonSchemaConverter {
  private static removeExamples(schema: Schema): Schema {
    if (typeof schema !== 'object' || schema === null) {
      return schema;
    }
    if (Array.isArray(schema)) {
      return schema.map(OpenApiToJsonSchemaConverter.removeExamples);
    }

    const newSchema = { ...schema };
    delete newSchema.example;

    for (const key in newSchema) {
      newSchema[key] = OpenApiToJsonSchemaConverter.removeExamples(newSchema[key]);
    }

    return newSchema;
  }

  private static processProperty(
    propSchema: Schema, requiredFields: string[], propName: string
  ): void {
    if (propSchema.nullable) {return;}

    if (!requiredFields.includes(propName)) {
      if (Array.isArray(propSchema.type)) {
        if (!propSchema.type.includes('null')) {
          propSchema.type.push('null');
        }
      } else if (typeof propSchema.type === 'string') {
        propSchema.type = [propSchema.type, 'null'];
      } else {
        propSchema.type = ['null'];
      }
    }

    if (propSchema.properties || propSchema.items) {
      this.processSchema(propSchema, propSchema.required || []);
    }
  }

  private static processSchema(schema: Schema, requiredFields: string[] = []): void {
    if (schema.properties) {
      for (const [propName, prop] of Object.entries(schema.properties)) {
        this.processProperty(
          prop as Schema, requiredFields, propName
        );
      }
    }

    if (schema.items) {
      this.processSchema(schema.items, schema.items.required || []);
    }
  }

  private static transformComponents(components: { [key: string]: Schema }): void {
    for (const component of Object.values(components)) {
      this.processSchema(component as Schema, (component as Schema).required || []);
    }
  }

  private static transformSchema(schema: Schema): void {
    if (schema.components?.schemas) {
      this.transformComponents(schema.components.schemas);
    }
  }

  private static addAdditionalPropertiesFalse(schema: Schema): void {
    if (schema.type === 'object') {
      schema.additionalProperties = false;
    }
    if (schema.properties) {
      for (const prop of Object.values(schema.properties)) {
        this.addAdditionalPropertiesFalse(prop);
      }
    }
    if (schema.items) {
      this.addAdditionalPropertiesFalse(schema.items);
    }
  }

  private static applyAdditionalProperties(schema: Schema): void {
    if (schema.components?.schemas) {
      for (const component of Object.values(schema.components.schemas)) {
        this.addAdditionalPropertiesFalse(component as Schema);
      }
    }
  }

  static async convertSwaggerToJsonSchema(service: string) {
    const schemaPath = path.join(`${API_DOCKS_DIRECTORY}/${service}_schema.json`);
    const api = await SwaggerParser.bundle(path.join(`${API_DOCKS_DIRECTORY}/${service}_spec3.json`));
    const schemaWithoutExamples = OpenApiToJsonSchemaConverter.removeExamples(api);
    OpenApiToJsonSchemaConverter.applyAdditionalProperties(schemaWithoutExamples);
    OpenApiToJsonSchemaConverter.transformSchema(schemaWithoutExamples);
    fs.writeFileSync(schemaPath, JSON.stringify(
      schemaWithoutExamples, null, 2
    ));
    console.log(`Open API successfully converted to JSON Schema and saved to ${service}_schema.json`);
  }
}
