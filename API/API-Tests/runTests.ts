import { execSync } from 'child_process';
import { analyzeTestResults } from './src/testResultsAnalyzer';

const environments: Record<string, string> = {
  dev: 'https://sandbox.apis.who.int/hq/dev',
  sit: 'https://sandbox.apis.who.int/hq/sit',
  uat: 'https://apis.who.int/hq/uat',
  prod: 'https://apis.who.int/hq',
};

const env = (process.argv[2] || 'dev').toLowerCase(); // dev | sit | uat | prod
const apiVersion = (process.argv[3] || '').toLowerCase(); // v2 | v3 | v4
let suiteFolder = process.argv[4] || '';
let testType = (process.argv[5] || '').toLowerCase(); // security | functional | ''

if ((suiteFolder === 'functional' || suiteFolder === 'security') && !testType) {
  testType = suiteFolder;
  suiteFolder = '';
}

if (testType === 'functional') {
  if (env !== 'dev' || apiVersion !== 'v4') {
    console.log(`[runTests] Functional tests are only enabled for DEV v4 — skipping for ${env.toUpperCase()} ${apiVersion || '(no version)'}.`);
    process.exit(0);
  }
}

const apiUrl = environments[env];
if (!apiUrl) {
  console.error(`[runTests] Unsupported environment: ${env}`);
  process.exit(1);
}

const ENV_UPPER = env.toUpperCase();
const suiteForReporting = testType || 'all';

let command =
  `cross-env ` +
  `ENV=${ENV_UPPER} ` +
  `TEST_SUITE=${suiteForReporting} ` +
  `API_URL=${apiUrl} ` +
  `API_VERSION=${apiVersion} ` +
  `npx playwright test`;

if (suiteFolder) {
  command += ` tests/${suiteFolder}`;
}

if (testType === 'functional') {
  command += ' --grep=@functional --grep-invert=@security';
} else if (testType === 'security') {
  command += ' --grep=@security --grep-invert=@functional';
}

if (apiVersion === 'v2') {
  command += ' --project=phase2';
} else if (apiVersion === 'v3') {
  command += ' --project=phase3';
} else if (apiVersion === 'v4') {
  command += ' --project=phase4';
} else if (apiVersion) {
  console.error(`[runTests] Unsupported API version: ${apiVersion}`);
  process.exit(1);
}

try {
  console.log(`[runTests] Environment: ${env}`);
  console.log(`[runTests] API Version: ${apiVersion}`);
  console.log(`[runTests] Suite Folder: ${suiteFolder}`);
  console.log(`[runTests] Test Type: ${testType}`);
  console.log(`[runTests] Command: ${command}`);
  execSync(command, { stdio: 'inherit' });
  
  console.log(`[runTests] Exporting test metrics...`);
  analyzeTestResults();
} catch (error) {
  console.error(`An error occurred: ${error}`);
  console.error('Error: Not all tests executed successfully.');
  process.exit(1);
}
