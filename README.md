# BMS DevOps

Welcome to the WHO BMS DevOps repository. This repository contains the BMS system, API Tests, and code scans.

## Testing Status

The following badges show the current status of our automated testing pipelines across different environments:

### API Test Status by Environment

| Environment | Status | Coverage |
|-------------|--------|----------|
| **DEV** | [![API Tests DEV](https://dev.azure.com/WHOHQ/BMSDEVOPS/_apis/build/status/mulesoft-tests-dev?branchName=develop)](https://dev.azure.com/WHOHQ/BMSDEVOPS/_build/latest?definitionId=899&branchName=develop) | ![Coverage](https://img.shields.io/badge/coverage-pending-yellow) |
| **SIT** | [![API Tests SIT](https://dev.azure.com/WHOHQ/BMSDEVOPS/_apis/build/status/mulesoft-tests-sit?branchName=develop)](https://dev.azure.com/WHOHQ/BMSDEVOPS/_build/latest?definitionId=900&branchName=develop) | ![Coverage](https://img.shields.io/badge/coverage-pending-yellow) |
| **UAT** | [![API Tests UAT](https://dev.azure.com/WHOHQ/BMSDEVOPS/_apis/build/status/mulesoft-tests-uat?branchName=develop)](https://dev.azure.com/WHOHQ/BMSDEVOPS/_build/latest?definitionId=901&branchName=develop) | ![Coverage](https://img.shields.io/badge/coverage-pending-yellow) |
| **PROD** | [![API Tests PROD](https://dev.azure.com/WHOHQ/BMSDEVOPS/_apis/build/status/mulesoft-tests-prod?branchName=main)](https://dev.azure.com/WHOHQ/BMSDEVOPS/_build/latest?definitionId=902&branchName=main) | ![Coverage](https://img.shields.io/badge/coverage-pending-yellow) |

### Overall Pipeline Status

[![Overall Build Status](https://dev.azure.com/WHOHQ/BMSDEVOPS/_apis/build/status/mulesoft-integration-tests-dev?branchName=develop)](https://dev.azure.com/WHOHQ/BMSDEVOPS/_build/latest?definitionId=898&branchName=develop)

### About These Tests

- **DEV Environment**: Runs comprehensive API tests including security validations
- **SIT Environment**: Runs functional API tests for system integration testing
- **UAT Environment**: Runs user acceptance testing scenarios
- **PROD Environment**: Runs critical path validation tests

All tests are built using [Playwright](https://playwright.dev/) and integrate with Azure Test Plans for comprehensive test reporting and traceability.

### Test Reports & Documentation

- 📊 **Azure Test Plans**: [View Test Plans](https://dev.azure.com/WHOHQ/BMSDEVOPS/_testPlans/define?planId=39993)
- 📈 **Detailed Test Reports**: Available in Azure DevOps after each pipeline run
- 📋 **Test Documentation**: [API Test README](./API/API-Tests/README.md)
- 🔗 **Pipeline Definitions**: [Pipeline Configurations](./API/.pipelines/tests/)

### Running Tests Locally

You can run API tests locally for any environment:

```bash
cd API/API-Tests

# Install dependencies
npm install

# Run tests for specific environments
npm run test.api.dev    # DEV environment
npm run test.api.sit    # SIT environment  
npm run test.api.uat    # UAT environment
npm run test.api.prod   # PROD environment
```

For detailed setup and configuration instructions, see the [API Tests README](./API/API-Tests/README.md).

---

## Pull Request Requirements

Pull requests that modify files in `API/API-Tests/` or `.github/actions/code-check/` must reference an Azure DevOps work item using the format `AB#[work_item_number]` (e.g., `AB#12345`). 

**Requirements for API-Tests and code-check changes:**
- Include Azure DevOps work item reference in PR title or description using `AB#12345` format
- Ensure bidirectional linking: the Azure DevOps work item must link back to the GitHub PR
- Use the provided PR templates which include checkboxes to confirm compliance

**Automated validation** will check for these requirements on PRs that modify the specified folders.

# API

This section contains all API-related implementations and configurations.
