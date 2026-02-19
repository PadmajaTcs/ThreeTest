import fs from 'fs';
import path from 'path';
import { MulesoftPlatformApiClient } from './client';

export class SchemaVersionManager {
  readonly mulesoftPlatformApiClient: MulesoftPlatformApiClient;
    
  constructor(mulesoftPlatformApiClient: MulesoftPlatformApiClient) {
    this.mulesoftPlatformApiClient = mulesoftPlatformApiClient;
  }
    
  async getVersions(service: string, versionFile: string): Promise<Record<string, string>> {
    const assetInfo = await this.mulesoftPlatformApiClient.getMulesoftAssetInfo(service);
    const latestVersion = assetInfo.version;
        
    let storedVersion = '';
        
    try {
      const directory = path.dirname(versionFile);
      if (!fs.existsSync(directory)) {
        fs.mkdirSync(directory, { recursive: true });
      }
      if (fs.existsSync(versionFile)) {
        storedVersion = fs.readFileSync(versionFile, 'utf-8').trim();
      } else {
        // Create the file with an empty or default version if it doesn't exist
        fs.writeFileSync(versionFile, '0.0.0');
        storedVersion = '0.0.0';
      }
    } catch (error) {
      console.error(`Error reading or creating version file: ${error.message}`);
      // Set a default version to force update on first run
      storedVersion = '0.0.0';
    }
        
    return { latestVersion, storedVersion };
  }

  saveVersion(versionFile: string, latestVersion: string) {
    try {
      const directory = path.dirname(versionFile);
      if (!fs.existsSync(directory)) {
        fs.mkdirSync(directory, { recursive: true });
      }
            
      fs.writeFileSync(versionFile, latestVersion);
    } catch (error) {
      console.error(`Error saving version file: ${error.message}`);
      throw error;
    }
  }
}