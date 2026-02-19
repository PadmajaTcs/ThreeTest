# Playwright Automation

## Other Automation Testing Repositories

1. [SPM Automated E2E Tests](https://github.com/WorldHealthOrganization/BMSAUTOMATIONSPM)
2. [Mulesoft Automated API Tests](../../API/API-Tests/)
3. [One Network E2E Tests](https://github.com/WorldHealthOrganization/BMSAUTOMATIONONE)

## Tech Stack

- TypeScript
- Playwright

## Requirements

- Node version 18 or higher (CI uses Node 20)
- npm installed
- Visual Studio Code

## Table Of Contents

1. [Overview](#overview)
2. [Set environment variables](#set-environment-variables)
3. [Running tests](#running-tests)
   - [Run tests from Test View (visual, no report)](#run-tests-using-playwright-vs-code-extension-just-by-click)
   - [Run tests using Playwright UI Mode (visual, no report)](#run-tests-using-playwright-ui-mode)
   - [Run tests from terminal (visual and with report)](#run-tests-from-terminal)
4. [Updating SIT and DEV Configurations](#updating-sit-and-dev-configurations)
5. [How to report issues in Azure DevOps](#how-to-report-issues-in-azure-devops)
6. [Reporter configuration for Azure DevOps](#reporter-configuration-for-azure-devops)
7. [Code validation](#code-validation)
8. [OpenAPI typings and schemas generation](#openapi-typings-and-schemas-generation)
9. [Mulesoft API Policies and Contracts Extraction Scripts](#mulesoft-api-policies-and-contracts-extraction-scripts)
10. [How to test Async APIs in Mulesoft](#how-to-test-async-apis-in-mulesoft)
11. [Local setup](#local-setup)
12. [Debugging a Failed Test with Playwright Trace Viewer](#debugging-a-failed-test-with-playwright-trace-viewer)

## Overview

There are 2 ways to run automated tests in this repository. Choose the one that best suits your setup:

1. **Codespaces** – good if you don’t have a local Node.js environment
2. **Local setup** – good if you prefer running tests directly on your machine

:large_blue_circle: After setting up your environment, make sure to set your environment variables – see [Set environment variables](#set-environment-variables) section.

## Set Environment Variables

- To run tests locally, you must create separate environment files for each environment:

- `.env.dev` &nbsp;— for DEV environment
- `.env.sit` &nbsp;— for SIT environment
- `.env.uat` &nbsp;— for UAT environment
- _(Optional: `.env.prod` if needed)_

**Example `.env.dev`:**

```sh
API_URL="<url of DEV environment>"
API_VERSION="v4"
CLIENT_SECRET="<your dev client_secret>"
CLIENT_ID="<your dev client_id>"
AZURE_CLIENT_SECRET="<your azure dev client_secret>"
AZURE_CLIENT_ID="<your azure dev client_id>"
AZURE_SCOPE="api://xxxx/.default"
PROXY_CLIENT_SECRET="<your proxy client_secret>"
PROXY_CLIENT_ID="<your proxy client_id>"
AZURE_TOKEN="<your azure_token>"
MULESOFT_USERNAME="<your mulesoft username>"
MULESOFT_PASSWORD="<your mulesoft password>"
```

- For `.env.sit`, use the same structure but with SIT values.

---

- :red_circle: **Your `AZURE_TOKEN` must have access to Test Plans.**
- :large_blue_circle: **When running tests via [Test View](#run-tests-using-playwright-vs-code-extension-just-by-click) or [UI Mode](#run-tests-using-playwright-ui-mode), ensure your environment variables are set.**
- :large_blue_circle: **In CI/CD, environment variables are injected from Azure DevOps variable groups. Locally, values are read from `.env.dev` or `.env.sit`.**

**Minimal required variables:**

```sh
API_URL="<url of environment>"
API_VERSION="v4" # current default API version
```

## Open Remote Desktop using Codespaces

1. Navigate to the "Ports" tab (usually found in the bottom panel).
2. Locate port `6080` in the list of available ports.
3. Click on the link for port `6080` or the "Open in Browser" icon next to port `6080`.

![Ports](assets/ports.png)

4. Your browser will automatically open the remote desktop running on port `6080`.
5. :red_circle: (Codespaces only) Enter the password `vscode` to access the desktop.
6. :large_blue_circle: (Optional) If you run tests using [Terminal](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#run-tests-from-terminal), you need to browse port `9323` to view the report.

## Running tests

A concise guide on executing your tests using various methods, including the Playwright VS Code extension, Playwright UI Mode, and terminal commands. Choose the method that best suits your needs and follow the steps provided.

### Run tests using Playwright VS Code extension just by click

- The test runner extension is located in the right side menu and looks like a test tube

![Test tube](assets/test-tube.png)

1. **Running Individual Tests**:

   - Click the green triangle next to your test to execute a specific test. Once completed, you'll see a green or red tick next to the test block indicating the status.

2. **Running Group of Tests**:

   - Click the green triangle next to your tests block to execute a group of tests. Once completed, you'll see a green or red tick next to the tests block indicating the status.

3. **Troubleshooting**
   - If the tests are not displayed in extension, just click the refresh button next to "TEST EXPLORER" header

---

Check this [Guide](https://playwright.dev/docs/getting-started-vscode#running-tests) for more advanced options

### Run tests using Playwright UI Mode

1. **Launching UI Mode**:
   - To start the UI Mode, run the command:

```sh
npm run test.ui
```

> If using Codespaces, make sure the remote desktop on port 6080 is open.

You’ll be able to:

See a list of test files

Run individual tests or suites

Inspect traces for each test

Debug failed tests visually

---

Check this [Guide](https://playwright.dev/docs/test-ui-mode#running-tests-in-ui-mode) for more advanced options

### Run Tests from terminal

- Run API Tests for DEV env

```sh
npm run test.api.dev.v4.security
```

- Run API Tests for SIT env

```sh
npm run test.api.sit.v4.security
```

- Run API Tests for UAT env

```sh
npm run test.api.uat.v4.security
```

#### Note:

- We do not run automated tests directly against PROD.
- Validate in UAT and follow the release process.

These scripts use dotenv-cli to load .env.[env] before running Playwright.
CI pipelines ignore these files and use Azure DevOps variable groups instead.

#### Usage for `npm run test.api`

Run Playwright tests for different environments. The script accepts four positional arguments; any omitted argument will use a sensible default so you can run a quick command or provide a full configuration for CI-like runs.

```bash
npm run test.api [env] [version] [suite] [type]
```

Parameters

| Argument  | Default | Description                                                                                                                                  |
| --------- | :-----: | -------------------------------------------------------------------------------------------------------------------------------------------- |
| `env`     |  `dev`  | Environment to run against. One of: `dev`, `sit`, `uat`, `prod`. Controls which `.env.<env>` file is loaded (e.g. `.env.dev`).               |
| `version` |  `v4`   | API version: `v4` (current — DEV/SIT/UAT), `v3` (legacy — mainly PROD), `v2` (deprecated).                                                   |
| `suite`   |  (all)  | Test suite folder name under `tests/${version}/` (for example: `eapi-bms-proxy-hq`). Leave empty to run all suites for the chosen `version`. |
| `type`    |  (all)  | Optional filter to run `functional` or `security` tests only. Omit to run both. Note: functional tests are primarily for DEV/v4.             |

Examples

# Functional tests run only for DEV v4

```bash
npm run test.api dev v4 <suite> functional
```

Run all suites using defaults (dev, v4):

```bash
npm run test.api
```

Notes

- The scripts use `dotenv-cli` to load `.env.<env>` before running Playwright. Locally, create `.env.dev`, `.env.sit`, etc. (these files are gitignored).
- CI pipelines load environment variables from Azure DevOps variable groups; they do not rely on local `.env` files.
- Avoid running tests directly against `prod` unless you have explicit approval — tests are intended for DEV/SIT/UAT validation.

How tests are split across environments

The test suite is split to keep PR validation fast and to avoid running functional (slow/side-effect) tests in non-development environments. The rules below are implemented in `playwright.config.ts` and enforced by `runTests.ts`.

| Environment       | API versions supported by CI | Test types allowed                                                         | Notes / How to run                                                                                                                                                                                 |
| ----------------- | ---------------------------: | -------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| DEV (local or CI) |         v4 (primary), v3, v2 | security & functional (functional only when ENV=DEV and API version is v4) | Local runs can execute both functional and security. CI (PRs) defaults to `security` to keep checks fast. Use `npm run test.api dev v4 <suite> functional` to run functional tests locally for v4. |
| SIT               |                 v4 (primary) | security                                                                   | CI runs security tests. Functional tests are ignored on SIT. Use `npm run test.api sit v4 <suite> security`.                                                                                       |
| UAT               |                       v3, v4 | security                                                                   | CI runs security tests. Functional tests disabled in CI/UAT.                                                                                                                                       |
| PROD              |                  v3 (legacy) | Typically none (do not run)                                                | Avoid running tests directly against PROD unless explicitly approved.                                                                                                                              |

Key implementation notes

- CI default: On CI, `TEST_SUITE` defaults to `security` so pull requests and automated pipelines run only security tests. Locally the default is `all` (both security and functional).
- Functional tests: The runner enforces that functional tests run only for `DEV` with `v4` — attempting to run functional tests against other envs will exit early (see `runTests.ts`).
- Playwright projects: The config defines separate projects for v2, v3 and v4 and splits security vs functional into separate projects (`phase3-security`, `phase3-functional`, `phase4-security`, `phase4-functional`). The functional projects are ignored unless `ENV === 'DEV'`.
- Use `runTests.ts` when you want a thin wrapper that sets `API_URL` and `API_VERSION` and composes the appropriate `npx playwright test` invocation for you (it mirrors the `npm` scripts).

runTests helper (quick reminder)

You can also run the convenience script directly. It sets the correct API_URL and picks the right Playwright projects:

```bash
# Node wrapper (uses built-in environment mappings)
node runTests.js dev v4 eapi-bms-proxy-hq security

# Or via npm script which proxies to the runner
npm run test.api dev v4 eapi-bms-proxy-hq security
```

Branch / pipeline matrix (how we run tests)

Below is the canonical matrix used by CI and release pipelines. It reflects the current implementation in `playwright.config.ts` and the run-time checks in `runTests.ts`:

| Branch      | Target env | Pipeline   | What runs                                                                                                                                             |
| ----------- | ---------- | ---------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| `develop`   | DEV        | build (CI) | v4 — security tests only (CI defaults to security to keep PR checks fast).                                                                            |
| `develop`   | DEV        | release    | v4 — functional tests (release pipelines may run functional tests against DEV/v4). Functional tests are enabled only when ENV=DEV and API_VERSION=v4. |
| `release`   | SIT        | build (CI) | v4 — security tests only. CI runs the security suite for SIT.                                                                                         |
| `release`   | SIT        | release    | SIT release pipeline runs v4 **security** tests only (no functional).                                                                                 |
| `main`      | UAT        | build (CI) | v4 — security tests only.                                                                                                                             |
| `supportv3` | UAT / PROD | build (CI) | v3 — security tests only (legacy support branch).                                                                                                     |

Notes / rationale

- Functional tests are intentionally restricted to DEV/v4 to avoid running slow or side-effect-causing tests in SIT/UAT/PROD. This is enforced by the Playwright config (functional projects are ignored unless `ENV === 'DEV'`) and by `runTests.ts` which exits early if you attempt to run functional tests on a non-DEV env or against a non-v4 API version.
- The CI job for pull requests and scheduled builds uses `TEST_SUITE=security` by default; release jobs can set `TEST_SUITE=functional` when they run in DEV.
- If you need an exception (for example, to validate a SIT release candidate with a small, safe functional subset), coordinate with the test owners and ensure the pipeline sets `ENV=DEV` or provides a guarded configuration — but this is discouraged for production stability reasons.

## Updating SIT and DEV Configurations

> **Who updates?**
>
> - **QA Engineers:** Update and test configurations in Postman and keep .env.dev / .env.sit up to date
> - **Admins:** Required if MuleSoft configuration changes are needed (e.g., invalid client or secret).
> - **Keys Ownership:** Currently, **Jerome Noel** is responsible for providing the correct keys.  
>   In the future, if ownership changes, please contact the assigned Admin (e.g., Jerome or Djamel).

---

### 📝 What Needs Updating?

- All environment variables for **SIT** and **DEV** in:
  - Postman environments
  - `.env.dev` and `.env.sit` files (these are gitignored)
  - Azure DevOps variable groups

---

### 📍 Where to Update

- **Postman:**  
  Create and maintain two separate environments: `SIT` and `DEV`.
- **Repository:**  
  Keep `.env.dev` / `.env.sit` updated locally (never committed).
- **Azure Pipelines Library:**  
  Update variable groups in Azure DevOps Pipelines Library to ensure pipeline runs use the correct and current values for all secrets and environment variables.

---

### ❓ Why Update?

- Keep SIT and DEV aligned with valid authentication credentials.
- Prevent test failures from expired or invalid secrets.
- Ensure QA can verify endpoints consistently.

---

### 🕒 When to Update?

- **Initial Setup:** When onboarding a new environment.
- **Regular Updates:**
  - Azure secret (`Azure_secret_BMS-TestAppfor`) expires **every year**.
    - _Current expiration: 6th August 2026._
  - Update after expiration or if invalid credentials cause errors.
- **Error Handling:**
  - If you see `401 Unauthorized`, `Invalid Client ID`, or `Invalid Secret` errors, Admin must push updated configuration to MuleSoft.

---

### 🛠️ Step-by-Step Process

#### 1. Create/Update Postman Environments

- Open Postman.
- Create two environments: **DEV** and **SIT**.
- Add/update these variables for each environment:

  ```
  MS_client_id_wrapper
  MS_client_secret_wrapper
  MS_client_id
  MS_client_secret
  mulesoftenv
  mulesofturl
  Azure_app_id_BMS-TestAppfor
  Azure_secret_BMS-TestAppfor   # (update after expiration date)
  mytoken
  Azure_scope_eapi_bms_proxy
  Azure_scope_eapi_bms_wd
  ```

#### 2. Check for Expired Keys

- Verify the expiration date of `Azure_secret_BMS-TestAppfor`.
- If expired, request a new secret from Admin and update the variable.

#### 3. Save Configurations

- **Export** both SIT and DEV environments from Postman as JSON.
- Save the exported files in `/environments`.
- Save `.env` files with the same variable values in the same location.

#### 4. Validate Configurations

- Run a test request (e.g., token retrieval).
- If you get `401 Unauthorized` or invalid client/secret errors:
  - Double-check values.
  - If still failing, contact the **Mulesoft Admin team** (currently handled by **Jerome**) — MuleSoft configuration may need updates (pushed via code).

---

> **Tip:**  
> Always keep your `.env` and Postman environment files up to date to avoid authentication issues and test failures.

## How to report issues in Azure DevOps

1. **Navigate to Azure DevOps Boards**:

   - Open your Azure DevOps project
   - Click on the "Boards" tab in the left sidebar
   - Select "Work items"

2. **Create a New Bug**:

   - Click the "+ New Work Item" button at the top
   - Select "Bug" from the dropdown menu

3. **Complete Required Bug Information**:

   - **Title**: Write a clear, concise description of the issue
   - **Repro Steps**: List detailed steps to reproduce the bug
   - **System Info**: Include browser/device information, relevant versions
   - **Priority**: Set based on business impact
   - **Assigned To**: Leave default or assign to appropriate team member

4. **Important: Add Required Tags**:

   - Click "Add Tags" field and pick:
     - `MuleSoft`
     - `WHOINTERNAL`

5. **Link to Epic 83901**:

   - In the "Related Work" section, click "+ Add link"
   - Select "Link type" as "Parent"
   - In the "Work items to link" field, enter `83901`
   - Click "Add Link" to create the link

6. **Add Supporting Information**:

   - Attach screenshots, logs, or video recordings
   - Include any error messages exactly as they appear
   - Specify expected behavior versus actual behavior

7. **Save the Bug**:

   - Click the "Save" button at the top of the form
   - Your bug is now tracked in the system with proper tagging and linking

8. **Monitor for Updates**:
   - You'll receive notifications when comments are added or status changes

# 🧪 API Test Validation Workflow

This GitHub Actions workflow ensures that changes to the API test suite (`API/API-Tests/`) do not break the test infrastructure or introduce invalid code/configuration.

It is designed to be **lightweight, fast, and focused on validation only**, without executing full test runs (which are handled in Azure DevOps).

---

## 📂 Trigger Conditions

The workflow runs **only on pull requests** that modify files in the following path:

```
API/API-Tests/**
```

---

## ✅ What This Workflow Does

| Step                           | Description                                                            |
| ------------------------------ | ---------------------------------------------------------------------- |
| `Checkout repo`                | Clones the repo on the GitHub Actions runner                           |
| `Install dependencies`         | Installs project dependencies via `npm ci`                             |
| `Lint and format check`        | Runs ESLint and Prettier to ensure consistent code style               |
| `Validate env vars`            | Checks if required environment variables are present in the GitHub env |
| `Get changed TS files`         | Detects which `.ts` files were modified in the PR                      |
| `Compile changed TS files`     | Type-checks only the modified files using `tsc --noEmit`               |
| `Type-check playwright.config` | Validates that the Playwright config file is valid TypeScript          |

---

## 🚫 What This Workflow Does Not Do

This GitHub Action does **not** run the smoke tests.  
Full smoke tests for the `v2` and `v3` environments are executed in the existing **Azure DevOps pipelines**.

This separation ensures:

- ✅ Fast PR feedback (<5 minutes)
- ✅ Less duplication across CI platforms
- ✅ Clear separation of validation vs test execution

---

## 🔐 Environment Variables

The following environment variables are expected to be available in CI via **GitHub Secrets**:

- `API_URL`
- `API_VERSION`
- `ADO_CONFIG_ID`
- `ENV`
- `CLIENT_ID`
- `CLIENT_SECRET`
- `AZURE_CLIENT_ID`
- `AZURE_CLIENT_SECRET`
- `AZURE_TOKEN`
- `PROXY_CLIENT_ID`
- `PROXY_CLIENT_SECRET`
- `AZURE_SCOPE`
- `MULESOFT_USERNAME`
- `MULESOFT_PASSWORD`

Secrets should be added via:

```
GitHub → Settings → Secrets and variables → Actions → New repository secret
```

## 🔍 Environment Validation

**NEW**: The test suite now includes automatic environment variable validation to prevent noisy test failures in Azure DevOps when configuration is incorrect.

### How It Works

Before any tests run, the system validates:

- ✅ All required environment variables are present
- ✅ Environment variables have correct formats (URLs, API versions)
- ✅ No placeholder values (like `<your_client_id>`) remain
- ✅ Client IDs follow expected UUID format
- ✅ Environment detection from API_URL works correctly

### Validation Process

1. **Early Detection**: Validation runs as the first setup step in `tests/global.setup.ts`
2. **Fast Failure**: If validation fails, tests stop immediately with clear error messages
3. **Environment Detection**: Automatically detects DEV/SIT/UAT/PROD from API_URL
4. **Detailed Logging**: Shows exactly which variables are missing or invalid

### Manual Validation

You can run environment validation manually:

```bash
# Run validation script directly
npx ts-node src/utils/validateEnvironment.ts

# Or test with specific environment variables
API_VERSION=v4 API_URL=https://test-dev.example.com CLIENT_ID=test CLIENT_SECRET=test AZURE_CLIENT_ID=test AZURE_CLIENT_SECRET=test PROXY_CLIENT_ID=test PROXY_CLIENT_SECRET=test AZURE_TOKEN=test MULESOFT_USERNAME=test MULESOFT_PASSWORD=test npx ts-node src/utils/validateEnvironment.ts
```

### Troubleshooting Validation Errors

**Common Issues:**

- `❌ Missing or invalid environment variables`: Check your `.env` file or Azure DevOps variable groups
- `❌ Invalid format for API_VERSION`: Must be exactly `v2`, `v3`, `v4`
- `❌ Invalid format for API_URL`: Must be a valid URL (https://...)
- `⚠️ CLIENT_ID may not be in expected UUID format`: Check if using correct client ID format

**Benefits:**

- ✅ Prevents Azure DevOps test failures due to configuration issues
- ✅ Clear error messages instead of confusing authentication failures
- ✅ Faster feedback loop for environment configuration problems
- ✅ Reduces noise in CI/CD pipelines

## 📁 File Location

The workflow file lives at:

```
.github/workflows/api-tests-validation.yml
```

## Azure DevOps Test Plans Reporter

This project uses [`@alex_neo/playwright-azure-reporter`](https://www.npmjs.com/package/@alex_neo/playwright-azure-reporter)  
to automatically publish Playwright test results into **Azure DevOps Test Plans**.

---

### ⚙️ Example Configuration (`playwright.config.ts`)

```typescript
const azureTestPlansReporter = {
  orgUrl: process.env.AZURE_ORG_URL || 'https://dev.azure.com/WHOHQ',
  token: process.env.AZURE_TOKEN, // Service account PAT with Test Management: Read & Write
  planId: 39993,
  projectName: 'BMSDEVOPS',
  environment: 'AQA',
  logging: false,
  testRunTitle: 'Mulesoft API Test Run',
  publishTestResultsMode: 'testResult',
  uploadAttachments: false,
  testCaseIdMatcher: /@\[(\d+)\]|\[([\d,\s]+)\]/, // Links @[ID] tags to ADO test cases
  testRunConfig: {
    comment: 'Mulesoft API Test Run',
  },
};
```

---

### 📝 Requirements

- **Service Account PAT**  
  Set `AZURE_TOKEN` with Test Management: Read & Write scope.
- **Environment Variables**  
  Must be set in Azure DevOps pipeline (see [Set environment variables](#set-environment-variables)).
- **Test Case IDs**  
  Tests must include IDs in tags (e.g., `@[99101]`) to link results in Test Plans.

---

### ✅ Validation Checklist

- [ ] Set `AZURE_TOKEN` with correct permissions
- [ ] Configure all required environment variables in pipeline
- [ ] Add test case IDs in your test tags
- [ ] Run locally with `AZUREPWDEBUG=1` for debug logs

---

### 🔍 How to Validate Integration

1. **Run Tests Locally**  
   Set `AZUREPWDEBUG=1` to see debug logs.
2. **Check Azure DevOps**  
   Go to **Test Plans → Runs** and verify a run titled _Mulesoft API Test Run_ is created.
3. **Review Failed Tests**  
   If `uploadAttachments: true` is enabled, failed tests will include Playwright traces.

---

> ℹ️ **Tip:**  
> For more details, see the [@alex_neo/playwright-azure-reporter documentation](https://www.npmjs.com/package/@alex_neo/playwright-azure-reporter).

## Reporter configuration for Azure DevOps

### 📘 Overview

Playwright test results are automatically published to **Azure DevOps Test Plans** using [`@alex_neo/playwright-azure-reporter`](https://www.npmjs.com/package/@alex_neo/playwright-azure-reporter).  
Each run is linked to a specific **Azure environment configuration** (`DEV`, `SIT`, or `UAT`).

---

### ⚙️ What Changed

- Introduced **unique Azure Test Plan configuration IDs** for each environment.
- Split **security** and **functional** test suites to avoid overlap.
- Made **CI default to the `security` suite** for faster and more stable PR builds.

---

### 🧩 Example configuration (playwright.config.ts)

```ts
const azureTestPlansReporter: AzureReporterOptions = {
  orgUrl: 'https://dev.azure.com/WHOHQ',
  token: process.env.AZURE_TOKEN?.trim(),
  projectName: 'BMSDEVOPS',
  planId: 39993,
  environment: ENV, // DEV | SIT | UAT
  testRunTitle: `Mulesoft API – ${ENV} – ${TEST_SUITE}`,
  testRunConfig: {
    comment: `Mulesoft API Test Run (${ENV}, suite=${TEST_SUITE})`,
    configurationIds: CONFIG_ID ? [CONFIG_ID] : [],
  },
  publishTestResultsMode: 'testResult',
  uploadAttachments: true,
  attachmentsType: ['trace'],
  logging: false,
  testCaseIdMatcher: /@\[(\d+)\]|\[([\d,\s]+)\]/,
};
```

Quick notes

- Make sure `AZURE_TOKEN` (PAT) has Test Plans read/write permissions.
- `CONFIG_ID` controls which Azure Test Plan configuration is used for the run.

CI behaviour (short)

- CI (PRs / scheduled) runs only the `security` suite. This keeps PR checks fast and stable.
- Local/manual runs can use `TEST_SUITE=all` to run both suites.

Example environment selection code (used in the suite):

```ts
const TEST_SUITE = (process.env.TEST_SUITE ?? (CI ? 'security' : 'all')).toLowerCase();
```

Common commands

- Run security tests (DEV / SIT / UAT):

  ```sh
  npm run test.api.dev.v4.security
  npm run test.api.sit.v4.security
  npm run test.api.uat.v4.security
  ```

- Run functional tests (DEV only):

  ```sh
  npm run test.api.dev.v4.functional
  ```

What each command does

- Loads the correct `.env.<env>` file (dotenv-cli) for the chosen environment.
- Runs the requested test suite and pushes results to Azure Test Plans using the environment's `CONFIG_ID`.

Where to find the code

- Environment / suite logic: `src/utils/env-utils.ts`
- Azure reporter config: `playwright.config.ts`
- npm scripts that start runs: `package.json`

## Code Validation

The codebase includes automated validation checks to ensure all XML files adhere to architectural standards. These checks run automatically on Pull Requests and target only changed files. A script can also be executed manually to scan all files.

### How It Works

- **PR-Based Validation**: When a pull request is created or updated, the validation automatically runs against all changed XML files
- **Manual Execution**: Run `npm run codecheck` to validate all XML files in the project
- **Results**: Validation results appear in GitHub Actions logs and (for manual runs) in the `.github/actions/output` folder

### Key Validation Checks

The validator checks for the following scenarios:

1. **JSON Logger Detection**: Ensures `<json-logger:logger>` elements are not used
2. **HTTP Request Configuration**: Ensures HTTP configurations include required attributes
3. **HTTP Request Validation**: Verifies proper setup of HTTP requests based on path types
4. **SFTP Configuration**: Ensures SFTP configurations include required attributes
5. **Scheduler Configuration**: Validates flow elements containing schedulers
6. **Error Message Format**: Prevents usage of deprecated `error.muleMessage` pattern
7. **Correlation ID Usage**: Verifies proper use of correlation IDs in HTTP headers
8. **Logger Format**: Ensures logger elements follow the standard JSON format pattern
9. **Date Validation**: Verifies that date variables include proper validation functions
10. **AdLink Path Validation**: Checks that all XML references to file paths match the real folder structure (e.g., removes extra `implementation/` or `-v3` suffixes, and flags mismatches as `False` in the report)

[Dev Best Practices for API](https://dev.azure.com/WHOHQ/BMSDEVOPS/_wiki/wikis/Wiki/2264/Dev-Best-practices-for-API)
[Automated XML validation for MuleSoft API configuration in Pull Requests](https://worldhealthorg.sharepoint.com/:w:/r/sites/BMSTechnicalStream/_layouts/15/doc.aspx?sourcedoc=%7Ba2b7ebfa-be7c-4aa9-b2b7-65e4c83c8dd0%7D&action=edit)

### Example Output

When validation fails, you'll see clear error messages in the GitHub Actions logs, and mismatched paths reported in CSV:

```
::error::Date validation failures in path/to/file.xml:
- Variable 'effectiveDate' is missing required date validation expression
Variables with "date" in their name inside try blocks must include one of the following validation expressions:
1. fun validateDate(d) = if (d == d as Date {format: "yyyy-MM-dd"} as String {format: "yyyy-MM-dd"} ) d else fail("Invalid date")
2. fun validateDate(d) = if (d == d as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"} as String {format: "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"} ) d else fail("Invalid date")
```

### Running the Validation Locally

```bash
# Validate all files
npm run codecheck

# The results will be available in:
# - Terminal output
# - .github/actions/output folder (CSV/XLSX files)

```

## CI Checks: Environment

The Azure DevOps pipeline runs an environment check before executing Playwright tests:

### Environment Variables Check

```bash
npm run test.envvars
```

- **Purpose:** Fails early if required variables are missing or malformed.

---

## OpenAPI Typings and Schemas Generation

The project includes an automated process for generating up-to-date OpenAPI typings and JSON schemas. This workflow ensures that our client code always has access to the latest API definitions without requiring manual updates.

### Execution Context

This process executes as part of the test setup in the `global.setup.ts` file. Playwright uses this as a dependency for its test runs, ensuring that all API specifications are current before any tests execute. This pre-test execution guarantees that:

1. Tests always run against the most recent API definitions
2. Type inconsistencies are caught before test execution begins
3. Schema validation uses the latest contract specifications

### How It Works

The generation process automatically:

1. **Checks API Version**: Compares the currently stored version against the latest version available in Mulesoft
2. **Skips Unnecessary Work**: If the version hasn't changed, the process exits early
3. **Fetches Swagger V2 Specification**: Downloads the Swagger v2 specification with custom properties from Mulesoft
4. **Validates Changes**: Performs a diff check to identify what has changed
5. **Modernizes Format**: Transforms older Swagger v2 formats to OpenAPI v3
6. **Generates JSON Schemas**: Converts the OpenAPI definitions to standard JSON Schema format
7. **Generates TypeScript Types**: Creates TypeScript type definitions from the OpenAPI specification
8. **Updates Version Tracking**: Saves the new version number for future reference

## Mulesoft API Policies and Contracts Extraction Scripts

The project includes automated scripts for generating comprehensive tables of Mulesoft API contracts and policies. These scripts execute as part of the Playwright global setup process but are conditionally run based on the execution environment.

### Execution Context

These scripts run in `global.setup.ts` as Playwright setup hooks but include intelligent execution rules:

- **Skip on Local Development**: The scripts do not run in local development environments
- **Skip on Release Builds**: The scripts do not run during release pipeline executions
- **Run on CI Builds**: The scripts only execute in non-release CI environments

This selective execution strategy optimizes performance by generating documentation only when necessary.

### Contract Documentation

The "Get all contracts" script:

1. **Authenticates**: Obtains an access token from the Mulesoft Platform API
2. **Collects Data**: Retrieves contract information for all registered API services
3. **Generates CSV**: Creates a structured CSV file containing contract details
4. **Produces Excel**: Transforms the data into a formatted Excel report for analysis

### Policy Documentation

The "Get all policies" script:

1. **Authenticates**: Obtains an access token from the Mulesoft Platform API
2. **Collects Data**: Retrieves policy information for all registered API services
3. **Generates CSV**: Creates a structured CSV file containing policy configurations
4. **Produces Excel**: Transforms the data into a formatted Excel report for policy analysis

## Code Space setup

:technologist: This option is great for you if you don't have or don't want to create a local development environment running on NodeJs as well.

:large_blue_circle: Codespace lets you run a prepared environment from a browser as well!

### For new users

1. Sign up for a free [Github account](https://github.com/)
2. Click the button below in a new tab select needed options and let the container load.

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests)

3. [Set your environment variables](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#set-environment-variables) as soon as your workspace opens up
4. [Run tests from Test View (visual, no report)](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#run-tests-using-playwright-vs-code-extension-just-by-click) or [Run tests using Playwright UI Mode (visual, no report)](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#run-tests-using-playwright-ui-mode) or [Run tests from terminal (visual and with report)](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#run-tests-from-terminal)
5. If you're done working and want to close the workspace, use the "Stop codespace" command from the same "Codespaces" tab (You can find it by clicking the "Code" button usually located near the top of the repository page).

### Previously used GitHub Codespaces

1. **Navigate to the Repository**:

   - Go to the GitHub repository where you previously created a Codespace.

2. **Access Codespaces**:

   - Click on the "Code" button usually located near the top of the repository page, next to "Go to file" and "Add file" buttons, then open "Codespaces" tab.

3. **View Existing Codespaces**:

   - Here, you'll see a list of all your active Codespaces for that repository.

4. **Open a Codespace**:

   - To open an existing Codespace, simply click on its name or the "Open in Codespace" button. This will launch the Codespace in a new browser tab, allowing you to pick up where you left off.

5. **Close the Workspace**:
   - If you're done working and want to close the workspace, use the "Stop codespace" command from the same "Codespaces" tab.

---

- :red_circle: Always remember to close the workspace when you're done to avoid unnecessary usage, especially if you're on a free plan with limited hours.
- :large_blue_circle: Note that Codespace automatically saves the state of your workspace, so you can always return to it later without any data loss.

---

## Testing Async APIs in Mulesoft

### What Are Async APIs?

Async (Asynchronous) APIs run processes in the background and **do not provide immediate results**.  
You may only see the final status after several minutes in logs or the console.

**Example Postman Response:**

```json
{
  "message": "Success",
  "result": {
    "status": "running"
  }
}
```

> This means the process started successfully, but is still running in the background.

---

### 🛡️ Testing Approach for Mulesoft Async APIs

**Functional tests are NOT written for async APIs**  
because they don’t return immediate, verifiable results.

**Instead, we focus on _security tests_:**

- ✅ Authentication & authorization (client ID, client secret, tokens)
- ✅ Header validation (missing, invalid, malformed)
- ✅ JWT token checks (invalid, unsigned, forged, wrong alg/JKU)
- ✅ Compliance with security response codes/messages

---

### 🎥 Reference Video: How We Test Async APIs (MuleSoft)

If you’re new to our async API testing strategy, watch this short walkthrough video.  
It explains why we focus on security validations (instead of functional tests) and how we structure our requests.

📌 [Watch the Async API Testing Walkthrough Video](https://worldhealthorg.sharepoint.com/sites/BMSTechnicalStream/_layouts/15/stream.aspx?id=%2Fsites%2FBMSTechnicalStream%2FAutomated+Testing+Strategy+and+Framework%2FWHO+Automation+Testing%2FInitiatives%2FBMS%2FAsync+API+Testing+%28MuleSoft%29%2F2026-01-09+15-09-11.mov&startedResponseCatch=true&referrer=StreamWebApp.Web&referrerScenario=AddressBarCopied.view.1757fb36-6a3d-4a65-80e5-0d66a510e9f4)

> Tip: watch it once end-to-end, then come back and follow the examples below.

---

#### 🔎 Common Security Test Scenarios

- Missing or invalid `client_id` or `client_secret`
- Missing or invalid `Authorization` header
- Invalid JWT tokens (wrong signature, `alg:none`, forged JKU)
- Missing headers (e.g., `x-correlation-id`)

These tests confirm APIs **properly reject unauthorized requests**.

---

### 📦 Example Request Body for Security Validation

```json
{
  "credentials": {
    "client_id": "{{MS_client_id}}",
    "client_secret": "{{MS_client_secret}}"
  },
  "api": {
    "name": "papi-bms-scheduler",
    "method": "POST",
    "path": "/syncprojectapprovers2cvent",
    "queryparameters": {},
    "body": {
      "data": []
    },
    "correlationid": "INT1055-{{$guid}}"
  }
}
```

> **Note:**
>
> - The `"api.name"` field (e.g., `papi-bms-scheduler`) is **not relevant** for current testing, since we’re not triggering the background job itself.
> - In future, a postfix (e.g., `papi-bms-schedulertest`) will be used to indicate test requests and prevent real background jobs from running.
> - This approach will apply to all Mulesoft security tests across environments.

---

## Local setup

:technologist: This option is great for you if you want the code and execution on your local machine

### 1. Install Node LTS

1.  Use NVM for this installation by [following instructions](https://github.com/nvm-sh/nvm#install--update-script)
    - It should be just a single command to run in our terminal
      - **!Don't forget to restart your terminal!**
    - After installation, confirm install with `nvm --version`
2.  Install Node with `nvm install --lts`

- Confirm node installation with `node --version` and seeing `v16.x` or similar
- Confirm NVM is set to 16 for default by running the following commands:

```bash
nvm list #will show all versions
nvm use 16 #to use 16
nvm alias default 16.14.x #to set it to the default
```

````

### 2. Clone the repository

1. Sign up for a free [Github account](https://github.com/)

- Make sure you are logged into Github

2. Clone the repository to your machine. Must have [Git installed](https://git-scm.com/downloads)

```bash
git clone URL_OF_REPOSITORY
```

### 3. Installation

1. Open Folder in Visual studio code
2. Install dependencies

```sh
npm install
```

## Debugging a Failed Test with Playwright Trace Viewer

1. **Understanding the Trace Viewer**:

   - Playwright's Trace Viewer is a graphical tool that lets you view recorded traces of your Playwright tests. It provides a visual representation of the actions performed during the test run.

2. **Viewing the Trace**:
   - **UI Mode**: The trace viewer is a built-in feature if you use the [UI Mode](https://github.com/WorldHealthOrganization/bmsdevops/tree/develop/API/API-Tests#run-tests-using-playwright-ui-mode)
   - **Online**: You can also view traces online using [trace.playwright.dev](https://trace.playwright.dev/). Simply drag and drop your `trace.zip` file onto the page to view it.
   - **Locally**: Use the Playwright CLI to open the saved trace from the latest test execution:

```sh
npx playwright show-report
```

3. **Understanding the Trace Viewer Interface:**

   - **Actions List**: On the left side, you'll see a list of actions that Playwright performed. Clicking on each action will reveal details about it.
   - **Action Snapshots**: These are visual representations of the state of your web page at different points in time. (not visible during API testing)
   - **Call Log**: This shows logs related to the selected action.
   - **Source Code Location**: You can see where in your test code the action was triggered.
   - **Network Log**: This displays network requests made during the action.
   - **Console**: View any console outputs or errors for the action.

4. **How to Determine What Failed?**

   - Look for any actions in the list that might indicate an error or unexpected behavior.
   - Check the console section for any error messages.
   - Review the network log to see if there were any failed network requests.

5. **Why Did It Fail?**

   - The exact reason can vary, but here are some common causes:
     - **Network Issues**: A required network request might have failed or timed out.
     - **Script Errors**: There could be errors in the script or the web page's code.
     - **External Factors**: Sometimes external factors like third-party services, unexpected application errors can cause tests to fail.
     - **Bugs**: There might be a bug in the application or website being tested.

6. **Tips for Non-Technical Folks**:
   - Don't be overwhelmed by all the details. Start by looking at the action snapshots and network information to get an idea of what went wrong.
   - If something looks off or unexpected in the Network tab, that might be a clue to the root cause of the failure.
   - When in doubt, consult with someone more technical or familiar with the testing framework to help interpret the trace data.

---

Remember, debugging is a process of investigation. The Playwright Trace Viewer provides a wealth of information to help you understand what happened during your test, but it might take some time and practice to become proficient at interpreting the data.

[Playwright Trace-Viewer](https://playwright.dev/docs/trace-viewer)
````
