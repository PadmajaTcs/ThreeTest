/**
 * Environment Variable Validation Utility
 * Validates that all required environment variables are present and have correct formats
 * before running automated tests.
 */

interface ValidationResults {
  success: boolean;
  errors: string[];
  warnings: string[];
}

export class EnvironmentValidator {
  private requiredVariables: string[];
  private validationRules: Record<string, (value: string) => boolean>;

  constructor() {
    this.requiredVariables = [
      'CLIENT_SECRET',
      'CLIENT_ID',
      'API_URL',
      'API_VERSION',
      'AZURE_CLIENT_SECRET',
      'AZURE_CLIENT_ID',
      'PROXY_CLIENT_SECRET',
      'PROXY_CLIENT_ID',
      'MULESOFT_USERNAME',
      'MULESOFT_PASSWORD',
      'AZURE_SCOPE'
    ];

    const guid = '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}';

    this.validationRules = {
      API_VERSION: (value) => ['v2', 'v3', 'v4'].includes(value),
      API_URL: (value) => {
        try { new URL(value); return true; } catch { return false; }
      },
      // validate scope like api://<guid>/.default
      AZURE_SCOPE: (value) => new RegExp(`^api://${guid}/\\.default$`).test(value),
    };
  }

  validate(): ValidationResults {
    const results: ValidationResults = { success: true, errors: [], warnings: [] };
    console.log('🔍 Starting environment variable validation...');

    // Required variables (must be set and not placeholder)
    const missingVariables = this.requiredVariables.filter((variableName) => {
      const value = process.env[variableName];
      return !value || value.trim() === '' || isPlaceholderValue(value) || value === 'undefined';
    });
    if (missingVariables.length > 0) {
      results.success = false;
      results.errors.push(`❌ Missing or invalid environment variables: ${missingVariables.join(', ')}`);
    }

    // Format rules
    for (const [variableName, validator] of Object.entries(this.validationRules)) {
      const value = process.env[variableName];
      if (value && !validator(value)) {
        results.success = false;
        results.errors.push(`❌ Invalid format for ${variableName}: ${value}`);
      }
    }

    // Environment detection + cross-check scope vs environment
    const apiUrl = process.env.API_URL || '';
    const environment = this.detectEnvironment(apiUrl);
    if (environment) {
      console.log(`🌍 Detected environment: ${environment}`);
      const environmentErrors = this.validateEnvironmentSpecificVariables(environment);
      results.errors.push(...environmentErrors);
      if (environmentErrors.length > 0) { results.success = false; }

      // cross-check scope audience vs environment (best-effort)
      const scope = process.env.AZURE_SCOPE || '';
      const DEV_AUDIENCE = 'cafb21fa-ec17-4598-b7a1-23d7e3213305';
      const SIT_AUDIENCE = '63f7d861-b235-459d-9426-ec05413d14d5';
      if (environment === 'DEV' && scope.includes(SIT_AUDIENCE)) {
        results.success = false;
        results.errors.push('❌ AZURE_SCOPE points to SIT audience but API_URL is DEV.');
      }
      if (environment === 'SIT' && scope.includes(DEV_AUDIENCE)) {
        results.success = false;
        results.errors.push('❌ AZURE_SCOPE points to DEV audience but API_URL is SIT.');
      }
    }

    // UUID warnings for client IDs
    this.validateTokenFormats(results);

    return results;
  }

  detectEnvironment(apiUrl: string): string | null {
    const urlLowercased = apiUrl.toLowerCase();
    if (urlLowercased.includes('dev')) { return 'DEV'; }
    if (urlLowercased.includes('sit')) { return 'SIT'; }
    if (urlLowercased.includes('uat')) { return 'UAT'; }
    if (urlLowercased.includes('prod')) { return 'PROD'; }
    return null;
  }

  validateEnvironmentSpecificVariables(_environment: string): string[] {
    // Extend if environments diverge; currently same set
    return [];
  }

  validateTokenFormats(results: ValidationResults): void {
    const azureClientId = process.env.AZURE_CLIENT_ID;
    const clientId = process.env.CLIENT_ID;

    if (azureClientId && isPlaceholder(azureClientId)) {
      results.warnings.push(`⚠️  AZURE_CLIENT_ID is a placeholder: ${azureClientId}`);
    }
    if (clientId && isPlaceholder(clientId)) {
      results.warnings.push(`⚠️  CLIENT_ID is a placeholder: ${clientId}`);
    }
  }

  printResults(results: ValidationResults): void {
    if (results.success) {
      console.log('✅ Environment validation passed! All required variables are present.');
    } else {
      console.log('❌ Environment validation failed!');
      results.errors.forEach((error) => console.error(error));
    }
    if (results.warnings.length > 0) {
      console.log('⚠️  Warnings:');
      results.warnings.forEach((warning) => console.warn(warning));
    }
  }

  validateOrThrow(): ValidationResults {
    const results = this.validate();
    this.printResults(results);
    if (!results.success) {
      throw new Error(`Environment validation failed. Please check your environment variables:\n${results.errors.join('\n')}`);
    }
    return results;
  }
}

/* Helpers */
function isPlaceholderValue(value: string): boolean {
  // Treat common placeholders as invalid
  return /^(<.*?>|TBD|REPLACE_ME|CHANGE_ME|\$\(.*\))$/i.test(value?.trim?.() ?? '');
}
function isPlaceholder(value: string): boolean {
  return isPlaceholderValue(value);
}

// Script execution when run directly
if (require.main === module) {
  const validator = new EnvironmentValidator();
  try {
    validator.validateOrThrow();
    console.log('🎉 Environment validation completed successfully!');
    process.exit(0);
  } catch (error: any) {
    console.error('💥 Environment validation failed:', error.message);
    process.exit(1);
  }
}
