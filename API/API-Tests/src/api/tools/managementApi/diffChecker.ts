import fs from 'fs';
import path from 'path';
import { diff } from 'deep-diff';
import { API_DOCKS_DIRECTORY, TEMP_DIRECTORY } from '@data/paths';

const OUTPUT_FILE_PATH = path.join(TEMP_DIRECTORY, 'diff_output.json');

export class DiffChecker {
  static readJSON(filePath: string) {
    return JSON.parse(fs.readFileSync(filePath, 'utf-8'));
  }

  static checkForChanges(service: string): void {
    const oldSchemaPath = path.join(API_DOCKS_DIRECTORY, `${service}_spec2_old.json`);
    const newSchemaPath = path.join(API_DOCKS_DIRECTORY, `${service}_spec2.json`);

    if (!fs.existsSync(newSchemaPath)) {
      console.error('The new OAS file does not exist. Please generate it first.');
      return;
    }

    if (!fs.existsSync(oldSchemaPath)) {
      console.error('No old OAS file found for comparison.');
      return;
    }

    const oldJson = this.readJSON(oldSchemaPath);
    const newJson = this.readJSON(newSchemaPath);

    const differences = diff(oldJson, newJson);

    if (differences && differences.length > 0) {
      fs.writeFileSync(
        OUTPUT_FILE_PATH, JSON.stringify(
          differences, null, 2
        ), 'utf8'
      );
      console.log('Differences between different OAS file versions have been written to diff_output.json');
    }
  }
}