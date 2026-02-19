# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is the WHO BMS (Business Management System) DevOps repository containing a comprehensive integration platform with:

- **MuleSoft APIs**: Experience, Process, System, and Unitary APIs built on MuleSoft Runtime 4.3.0+
- **Workday Integration Studio Projects**: Custom integrations and business process automations for HR/Financial systems
- **Automated Testing Infrastructure**: Playwright-based API testing with Azure DevOps integration
- **Code Quality Validation**: Automated XML validation and code checking workflows

## Key Development Commands

### API Testing
```bash
# Navigate to API tests directory
cd API/API-Tests

# Install dependencies
npm install

# Run tests for specific environments
npm run test.api.dev     # DEV environment
npm run test.api.sit     # SIT environment  
npm run test.api.uat     # UAT environment
npm run test.api.prod    # PROD environment

# Run specific API version tests
npm run test.api.dev.v2  # v2 APIs in DEV
npm run test.api.dev.v3  # v3 APIs in DEV

# Run with custom parameters
npm run test.api [env] [version] [suite] [type]
# Example: npm run test.api dev v3 eapi-bms-proxy-hq functional

# Code quality checks
npm run lint.fix         # Fix ESLint issues
npm run prettier.write   # Format code with Prettier
npm run format          # Run both prettier and lint

# UI testing modes
npm run test.ui         # Playwright UI mode
```

### Code Validation
```bash
# Run automated code validation (from root directory)
npm run codecheck       # Validates all XML files for MuleSoft best practices
npm test               # Run Jest tests for code-check GitHub Action
```

### MuleSoft API Projects
```bash
# Each API has Maven-based builds in their implementation folders
cd API/[api-layer]/src/[api-name]/implementation
mvn clean install      # Build and test
mvn mule:deploy        # Deploy to CloudHub (with proper configuration)
```

## Architecture Overview

### API Layer Structure
The repository follows MuleSoft's API-led connectivity approach:

1. **Experience APIs (`API/Experience-API/`)**: Consumer-facing APIs
   - `eapi-bms-proxy-hq`: Main BMS proxy services
   - `eapi-bms-wd-hq`: Workday-specific experience layer
   - `eapi-bms-util-hq`: Utility and configuration services

2. **Process APIs (`API/Process-API/`)**: Business logic orchestration
   - `papi-bms-core-hq`: Core BMS business processes
   - `papi-bms-scheduler-hq`: Scheduling and batch operations
   - `papi-salesforceplatformevents-core-hq`: Salesforce event processing

3. **System APIs (`API/System-API/`)**: System-specific integrations
   - `sapi-workday-core-hq`: Direct Workday integration
   - `sapi-salesforce-core-hq`: Salesforce system integration
   - `sapi-one-core-hq`: OneNetwork system integration
   - `sapi-gsm-core-hq`: Global Service Management integration

4. **Unitary APIs (`API/Unitary-API/`)**: Testing and validation APIs
   - `api-cicdvalidator-hq`: CI/CD validation services
   - `api-testdevops-hq`: DevOps testing utilities

### Workday Integration Projects
Located in `Workday/` directory, containing Workday Studio integrations:
- **Common Components**: Shared Java utilities (`CommonCustomJava/`)
- **HR Integrations**: Employee lifecycle, payroll, time tracking
- **Finance Integrations**: Purchase orders, invoicing, payments, accruals
- **Reporting**: Custom report generation and data extraction
- Naming convention: `INT###_Description` for numbered integrations

### Testing Infrastructure
- **Framework**: Playwright with TypeScript
- **Environments**: DEV, SIT, UAT, PROD with separate configurations
- **Reporting**: Integrated with Azure Test Plans (Plan ID: 39993)
- **Validation**: Automated XML code quality checks for MuleSoft best practices
- **Coverage**: Functional, security, and integration testing

## Development Workflow

### Pull Request Requirements
For changes to `API/API-Tests/` or `.github/actions/code-check/`:
- Must reference Azure DevOps work item using format `AB#[work_item_number]`
- Requires bidirectional linking between GitHub PR and Azure DevOps work item
- Automated validation enforces these requirements

### Environment Variables
API testing requires these environment variables (store in `.env` file in `API/API-Tests/`):
```
CLIENT_SECRET=<your_client_secret>
CLIENT_ID=<your_client_id>
AZURE_CLIENT_SECRET=<your_azure_client_secret>
AZURE_CLIENT_ID=<your_azure_client_id>
PROXY_CLIENT_SECRET=<your_proxy_client_secret>
PROXY_CLIENT_ID=<your_proxy_client_id>
AZURE_TOKEN=<your_azure_token>
MULESOFT_USERNAME=<your_mulesoft_username>
MULESOFT_PASSWORD=<your_mulesoft_password>
API_URL=<environment_url>
API_VERSION=<v2_or_v3>
```

### Code Quality Standards
The repository enforces these validation rules through automated checks:
- No usage of deprecated `<json-logger:logger>` elements
- Proper HTTP request configuration with required attributes
- Standard error handling patterns (no `error.muleMessage` usage)
- Correlation ID usage in HTTP headers
- Date validation functions for date variables
- JSON logger format compliance
- SFTP and Scheduler configuration validation

### Testing Strategy
- **Local Development**: Use Playwright UI mode or VS Code extension
- **CI/CD**: GitHub Actions for validation, Azure DevOps for full test execution
- **Environments**: Each environment has dedicated test suites and configurations
- **Reporting**: Trace files and HTML reports for debugging failed tests

## File Structure Conventions

### MuleSoft Projects
```
API/[layer]/src/[api-name]/
├── design/           # RAML specifications and data types
├── implementation/   # Mule application code (pom.xml, src/)
├── e2e/             # Environment-specific test configurations
└── deploy.yaml      # Deployment configuration
```

### Workday Projects
```
Workday/[project-name]/
├── src/             # Custom Java components
├── ws/              # Web service configurations and XSLT
├── test/            # Test cases and data
└── WorkdayManifest.xml  # Project metadata
```

### Testing Structure
```
API/API-Tests/
├── src/             # Test utilities and fixtures
├── tests/           # Test cases organized by API version
├── playwright.config.ts  # Playwright configuration
└── runTests.ts      # Custom test runner
```