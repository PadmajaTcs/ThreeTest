import fs from 'fs';
import path from 'path';
import AdmZip from 'adm-zip';
import { APIRequestContext } from '@playwright/test';
import { MulesoftPlatformApiClient } from './client';
import { API_DOCKS_DIRECTORY } from '@data/paths';

const API_DOCKS_PATH = path.join(API_DOCKS_DIRECTORY);

export class OpenAPIExtractor {
  readonly apiClient: MulesoftPlatformApiClient;

  constructor(readonly request: APIRequestContext) {
    this.apiClient = new MulesoftPlatformApiClient(this.request);
  }

  async downloadZipFile(url: string, filename: string): Promise<void> {
    const apiResponse = await this.request.get(url);
    const bodyBuffer = await apiResponse.body();
    const filePath = path.join(API_DOCKS_PATH, filename);
    if (!fs.existsSync(API_DOCKS_PATH)) {
      fs.mkdirSync(API_DOCKS_PATH, { recursive: true });
    }
    fs.writeFileSync(filePath, bodyBuffer);
  }

  async extractAndRenameFile(
    zipFileName: string,
    specificFilePath: string,
    newFileName: string
  ): Promise<void> {
    const zipFilePath = path.join(API_DOCKS_PATH, zipFileName);
    const zip = new AdmZip(zipFilePath);
    const zipEntries = zip.getEntries();

    for (const entry of zipEntries) {
      if (entry.entryName === specificFilePath) {
        const outputPath = path.join(API_DOCKS_PATH, newFileName);
        zip.extractEntryTo(
          entry, API_DOCKS_PATH, false, true
        );
        await fs.promises.rename(path.join(API_DOCKS_PATH, entry.entryName), outputPath);
      }
    }
  }

  async fetchOpenApi(service: string): Promise<void> {
    const assetInfo = await this.apiClient.getMulesoftAssetInfo(service);
    const assetUrl = assetInfo.files[0].externalLink;
    const assetOldUrl = assetInfo.versions[1].files[0].externalLink;
    const zipFileName = `${service}_asset.zip`;
    const oldZipFileName = `${service}_asset_old.zip`;

    await this.downloadZipFile(assetUrl, zipFileName);
    await this.extractAndRenameFile(
      zipFileName, 'api.json', `${service}_spec2.json`
    );

    await this.downloadZipFile(assetOldUrl, oldZipFileName);
    await this.extractAndRenameFile(
      oldZipFileName, 'api.json', `${service}_spec2_old.json`
    );
  }
}
