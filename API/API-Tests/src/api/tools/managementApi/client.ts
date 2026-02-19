import { APIRequestContext } from '@playwright/test';
import { UrlConstructor } from './urlConstructor';

export class MulesoftPlatformApiClient {
  private mulesoftPlatformUrl = 'https://eu1.anypoint.mulesoft.com';
  private organizationId = '3f50a308-b636-4db8-84be-c62ad0c4dd31';
  private urlConstructor: UrlConstructor;

  constructor(readonly request: APIRequestContext) {
    this.urlConstructor = new UrlConstructor(this.mulesoftPlatformUrl, this.organizationId);
  }

  async getMulesoftAccessToken(): Promise<string> {
    const apiResponse = await this.request.post(this.urlConstructor.getLoginUrl(), {
      headers: {
        'Content-Type': 'application/json'
      },
      data: {
        username: process.env.MULESOFT_USERNAME,
        password: process.env.MULESOFT_PASSWORD
      },
    });
    const loginResponseJson = await apiResponse.json();
    const token = loginResponseJson.access_token as string;
    return token;
  }

  async getMulesoftEnvironments() {
    const apiResponse = await this.request.get(this.urlConstructor.getEnvironmentsUrl(), {
      headers: {
        Authorization: `Bearer ${process.env.MULESOFT_API_TOKEN}`,
      },
    });
    const responseJson = await apiResponse.json();
    const environments = responseJson.environments.map(env => ({
      name: env.name,
      id: env.id
    }));

    return environments;
  }

  async getMulesoftServiceApiId(environmentId: string, serviceApi: string) {
    const apiResponse = await this.request.get(this.urlConstructor.getApisUrl(environmentId), {
      headers: {
        Authorization: `Bearer ${process.env.MULESOFT_API_TOKEN}`,
      },
    });
    const responseJson = await apiResponse.json();
    const filteredAssets = responseJson.assets.filter(asset => asset.assetId === serviceApi);
    const id = filteredAssets[0].apis[0].id;

    return id;
  }

  async fetchApiContracts(environmentId: string, apiId: string) {
    const apiResponse = await this.request.get(this.urlConstructor.getApiContractsUrl(environmentId, apiId), { 
      headers: {
        Authorization: `Bearer ${process.env.MULESOFT_API_TOKEN}`,
      },
    });
    return await apiResponse.json();
  }

  async fetchApiPolicies(environmentId: string, apiId: string) {
    const apiResponse = await this.request.get(this.urlConstructor.getApiPoliciesUrl(environmentId, apiId), {
      headers: {
        Authorization: `Bearer ${process.env.MULESOFT_API_TOKEN}`,
      },
    });
    return await apiResponse.json();
  }

  async getMulesoftAssetInfo(service: string) {
    const apiResponse = await this.request.get(this.urlConstructor.getAssetsUrl(service), {
      headers: {
        Authorization: `Bearer ${process.env.MULESOFT_API_TOKEN}`,
      },
    });
    const responseJson = await apiResponse.json();
    return responseJson;
  }
}