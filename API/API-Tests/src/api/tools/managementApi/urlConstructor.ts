type apiType = 'api' | 'xapi';

export class UrlConstructor {
  private baseUrl: string;
  private baseExchangeUrl: string;
  private organizationsUrl: string;
  private assetsUrl: string;

  constructor(private platformUrl: string, private organizationId: string) {
    this.baseUrl = `${this.platformUrl}/apimanager`;
    this.baseExchangeUrl = `${this.platformUrl}/exchange`;
    this.organizationsUrl = `${this.baseUrl}/{apiVersion}/v1/organizations/${this.organizationId}`;
    this.assetsUrl = `${this.baseExchangeUrl}/api/v1/assets/${this.organizationId}`;
  }

  private getApiVersionUrl(apiVersion: apiType): string {
    return this.organizationsUrl.replace('{apiVersion}', apiVersion);
  }

  getLoginUrl(): string {
    return `${this.platformUrl}/accounts/login/`;
  }

  getEnvironmentsUrl(apiVersion: apiType = 'xapi'): string {
    return `${this.getApiVersionUrl(apiVersion)}/environments`;
  }

  getEnvironmentUrl(environmentId: string, apiVersion: apiType = 'api'): string {
    return `${this.getEnvironmentsUrl(apiVersion)}/${environmentId}`;
  }

  getApisUrl(environmentId: string, apiVersion: apiType = 'api'): string {
    return `${this.getEnvironmentUrl(environmentId, apiVersion)}/apis`;
  }

  getApiPoliciesUrl(
    environmentId: string, apiId: string, apiVersion: apiType = 'api'
  ): string {
    return `${this.getApisUrl(environmentId, apiVersion)}/${apiId}/policies?fullInfo=false`;
  }

  getApiContractsUrl(
    environmentId: string, apiId: string, apiVersion: apiType = 'xapi'
  ): string {
    return `${this.getApisUrl(environmentId, apiVersion)}/${apiId}/contracts`;
  }

  getAssetsUrl(service: string): string {
    return `${this.assetsUrl}/${service}/`;
  }
}