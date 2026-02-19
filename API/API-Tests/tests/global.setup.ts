/* eslint-disable playwright/no-skipped-test */
import test from '@playwright/test';
import path from 'path';
import { expect, test as setup } from '@fixtures/apiFixtureV2';
import { MulesoftPlatformApiClient } from '@api/tools/managementApi/client';
import { MulesoftApiService } from '@api/tools/managementApi/service';
import { OpenAPIExtractor } from '@api/tools/managementApi/openApiExtractor';
import { DiffChecker } from '@api/tools/managementApi/diffChecker';
import { OpenApiTransformer } from '@api/tools/managementApi/openApiTransformer';
import { OpenApiToJsonSchemaConverter } from '@api/tools/managementApi/openApiToSchemaConverter';
import { SchemaVersionManager } from '@api/tools/managementApi/schemaVersionManager';
import { API_SERVICES } from '@data/serviceEndpoint';
import { TEMP_DIRECTORY } from '@data/paths';
import { EnvironmentValidator } from '@utils/validateEnvironment';

function skipOnReleaseAndLocally() {
  const isCI = process.env.CI === 'true';
  const isRelease = process.env.IS_RELEASE === 'true';

  if (!isCI) {
    console.log('Skipping test: Not running in CI environment.');
    test.skip(true, 'Not running in CI environment.');
  } else if (isRelease) {
    console.log('Skipping test: Running in release mode.');
    test.skip(true, 'Running in release mode.');
  }
}

setup('Validate environment variables @envvars', async () => {
  console.log('🔍 Starting environment validation before running tests...');
  const validator = new EnvironmentValidator();
  try {
    validator.validateOrThrow();
    console.log('✅ Environment validation completed successfully!');
    const apiUrl = process.env.API_URL || '';
    const environment = validator.detectEnvironment(apiUrl);
    if (environment) {
      console.log(`🌍 Tests will run against ${environment} environment`);
    }
  } catch (error: unknown) {
    const msg = error instanceof Error ? error.message : String(error);
    console.error('❌ Environment validation failed:', msg);
    console.error('🛑 Stopping test execution to prevent noisy failures in Azure DevOps');
    throw error;
  }
});

setup('Get all contracts', async ({ request }) => {
  skipOnReleaseAndLocally();
  const mulesoftPlatformApiClient = new MulesoftPlatformApiClient(request);
  const mulesoftApiService = new MulesoftApiService(request);
  process.env.MULESOFT_API_TOKEN = await mulesoftPlatformApiClient.getMulesoftAccessToken();
  // eslint-disable-next-line playwright/no-standalone-expect
  expect(process.env.MULESOFT_API_TOKEN).not.toBe('undefined');
  await mulesoftApiService.generateCsv(API_SERVICES, 'contracts');
  await mulesoftApiService.generateContractsExcel();
});

setup('Get all policies', async ({ request }) => {
  skipOnReleaseAndLocally();
  const mulesoftPlatformApiClient = new MulesoftPlatformApiClient(request);
  const mulesoftApiService = new MulesoftApiService(request);
  process.env.MULESOFT_API_TOKEN = await mulesoftPlatformApiClient.getMulesoftAccessToken();
  // eslint-disable-next-line playwright/no-standalone-expect
  expect(process.env.MULESOFT_API_TOKEN).not.toBe('undefined');
  await mulesoftApiService.generateCsv(API_SERVICES, 'policies');
  await mulesoftApiService.generatePoliciesExcel();
});

setup('Generate OpenAPI typings and schemas if version updated', async ({ request }) => {
  const service = 'eapi-bms-proxy-hq';
  try {
    const VERSION_FILE = path.join(TEMP_DIRECTORY, `${service}_version.txt`);
    const mulesoftPlatformApiClient = new MulesoftPlatformApiClient(request);
    process.env.MULESOFT_API_TOKEN = await mulesoftPlatformApiClient.getMulesoftAccessToken();
    // eslint-disable-next-line playwright/no-standalone-expect
    expect(process.env.MULESOFT_API_TOKEN).not.toBe('undefined');

    const versionManager = new SchemaVersionManager(mulesoftPlatformApiClient);
    const { latestVersion, storedVersion } = await versionManager.getVersions(service, VERSION_FILE);
    if (storedVersion === latestVersion) {
      console.log(`Version ${latestVersion} already up to date. Skipping schema generation.`);
      return;
    }
    const openApiExtractor = new OpenAPIExtractor(request);
    await openApiExtractor.fetchOpenApi(service);
    DiffChecker.checkForChanges(service);
    OpenApiTransformer.transformToV3(service);
    await OpenApiToJsonSchemaConverter.convertSwaggerToJsonSchema(service);
    versionManager.saveVersion(VERSION_FILE, latestVersion);
  } catch (error) {
    console.error(`Error during OpenAPI schema generation for ${service}:`, error);
    throw error;
  }
});

setup('Get access token for current environment', async ({ apiClient }) => {
  const apiUrl = `${process.env.API_URL ?? ''}`.toLowerCase();
  const isDevOrSit = apiUrl.includes('/hq/dev') || apiUrl.includes('/hq/sit');
  test.skip(!isDevOrSit, 'Skip token: API_URL must contain /hq/dev or /hq/sit');

  if (!process.env.AZURE_CLIENT_ID || !process.env.AZURE_CLIENT_SECRET) {
    throw new Error('Missing AZURE_CLIENT_ID or AZURE_CLIENT_SECRET for current environment.');
  }
  if (!process.env.AZURE_SCOPE) {
    throw new Error('Missing AZURE_SCOPE for current environment.');
  }

  process.env.API_TOKEN = await apiClient.oAuth.getAccessToken();
  // eslint-disable-next-line playwright/no-standalone-expect
  expect(process.env.API_TOKEN).not.toBe('undefined');
});