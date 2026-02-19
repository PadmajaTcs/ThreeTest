import fs from 'fs';
import path from 'path';
import { execSync } from 'child_process';
import { API_DOCKS_DIRECTORY, TEMP_DIRECTORY } from '@data/paths';

const TYPES_FILE_PATH = path.join(TEMP_DIRECTORY, 'types.ts');

export class OpenApiTransformer {
  static transformToV3(service: string): void {
    const inputPath = path.join(`${API_DOCKS_DIRECTORY}/${service}_spec2.json`);
    const outputPath = path.join(`${API_DOCKS_DIRECTORY}/${service}_spec3.json`);
    this.transformSwaggerToOpenApi(inputPath, outputPath);
    this.processXAmfUniontTags(outputPath);
    this.generateTypings(outputPath, TYPES_FILE_PATH);
  }

  private static processXAmfUniontTags(filePath: string): void {
    const openApiDoc: any = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    this.transformDocument(openApiDoc);
    fs.writeFileSync(
      filePath, JSON.stringify(
        openApiDoc, null, 2
      ), 'utf8'
    );
  }

  private static transformDocument(document: any): void {
    if (document.components?.schemas) {
      for (const schemaKey in document.components.schemas) {
        this.transformSchema(document.components.schemas[schemaKey]);
      }
    }

    if (document.paths) {
      for (const pathKey in document.paths) {
        const pathItem = document.paths[pathKey];
        for (const method in pathItem) {
          const operation = pathItem[method];
          if (operation.responses) {
            this.transformResponses(operation.responses);
          }
        }
      }
    }
  }

  private static transformSchema(schema: any, insideResponse: boolean = false): void {
    if (schema['x-amf-union']) {
      if (insideResponse) {
        schema.oneOf = schema['x-amf-union'];
      } else {
        const unionTypes = schema['x-amf-union'].map(typeObj => typeObj.type);
        if (unionTypes.includes('null')) {
          const baseType = unionTypes.find(type => type !== 'null');
          if (baseType) {
            schema.type = baseType;
            schema.nullable = true;
          }
        } else {
          schema.oneOf = schema['x-amf-union'];
        }
      }
      delete schema['x-amf-union'];
    }

    if (schema.properties) {
      for (const key in schema.properties) {
        this.transformSchema(schema.properties[key]);
      }
    }

    if (schema.items) {
      this.transformSchema(schema.items);
    }
  }

  private static transformResponses(responses: any): void {
    for (const status in responses) {
      const response = responses[status];
      if (response.content) {
        for (const contentType in response.content) {
          const contentSchema = response.content[contentType].schema;
          if (contentSchema) {
            this.transformSchema(contentSchema, true);
          }
        }
      }
    }
  }

  private static transformSwaggerToOpenApi(inputPath: string, outputPath: string): void {
    execSync(`npx swagger2openapi ${inputPath} --outfile ${outputPath}`, { stdio: 'inherit' });
  }

  private static generateTypings(inputPath: string, outputPath: string): void {
    execSync(`npx openapi-typescript ${inputPath} --output ${outputPath}`, { stdio: 'inherit' });
  }
}
