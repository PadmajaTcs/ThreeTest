import type { PlaywrightTestConfig } from '@playwright/test';
import { devices } from '@playwright/test';
import { AzureReporterOptions } from '@alex_neo/playwright-azure-reporter/dist/playwright-azure-reporter';

const ENV = (process.env.ENV ?? 'DEV').toUpperCase(); // DEV | SIT | UAT | PROD
console.log(`[PW] ENV=${ENV}`);

const CI = process.env.CI === 'true';

// IMPORTANT: TEST_SUITE is now used ONLY for reporting/title (not for filtering).
// Filtering happens in runTests.ts via CLI flags: --grep/--grep-invert
const TEST_SUITE = (process.env.TEST_SUITE ?? (CI ? 'security' : 'all')).toLowerCase();

if (CI) {
  console.log('[playwright.config.ts] CI detected: skipping .env file loading');
} else {
  console.log('[playwright.config.ts] Local run: dotenv-cli should load .env.<env>');
}

const AZURE_TOKEN = (process.env.AZURE_TOKEN ?? '').replace(/^\uFEFF/, '').trim();
const CONFIG_ID = process.env.ADO_CONFIG_ID
  ? Number(process.env.ADO_CONFIG_ID)
  : (CI ? (() => { throw new Error('ADO_CONFIG_ID required in CI'); })() : undefined);

const azureTestPlansReporter: AzureReporterOptions = {
  orgUrl: 'https://dev.azure.com/WHOHQ',
  token: AZURE_TOKEN,
  projectName: 'BMSDEVOPS',
  planId: 39993,
  testRunTitle: `Mulesoft API – ${ENV} – ${TEST_SUITE}`,
  testRunConfig: {
    comment: `Mulesoft API Test Run (${ENV}, suite=${TEST_SUITE})`,
    configurationIds: CONFIG_ID ? [CONFIG_ID] : [],
  },
  environment: ENV,
  publishTestResultsMode: 'testResult',
  uploadAttachments: true,
  attachmentsType: ['trace'],
  logging: false,
  testCaseIdMatcher: /@\[(\d+)\]|\[([\d,\s]+)\]/,
};

const config: PlaywrightTestConfig = {
  testDir: './tests',
  timeout: 60_000,
  expect: { timeout: 25_000 },
  fullyParallel: true,
  forbidOnly: !!CI,
  retries: 0,
  workers: CI ? 2 : 2,
  outputDir: 'test-results',
  reporter: CI
    ? [
      ['junit', { outputFile: 'test-results/e2e-xml-results.xml' }],
      ['list'],
      ['@alex_neo/playwright-azure-reporter', azureTestPlansReporter],
      ['json', { outputFile: 'test-results/e2e-json-results.json' }],
    ]
    : [
      ['list'],
      ['html', { open: 'always' }],
      ['@alex_neo/playwright-azure-reporter', azureTestPlansReporter],
      ['json', { outputFile: 'test-results/e2e-json-results.json' }],
    ],

  use: {
    actionTimeout: 25_000,
    trace: 'on',
    video: 'on',
    headless: true,
  },

  projects: [
    { name: 'setup', testMatch: '**/*.setup.ts' },

    {
      name: 'phase2',
      use: { ...devices['Desktop Chrome'] },
      grep: /@v2/,
      dependencies: ['setup'],
    },
    {
      name: 'phase3',
      use: { ...devices['Desktop Chrome'] },
      grep: /@v3/,
      dependencies: ['setup'],
    },
    {
      name: 'phase4',
      use: { ...devices['Desktop Chrome'] },
      grep: /@v4/,
      dependencies: ['setup'],
    },
  ],
};

export default config;
