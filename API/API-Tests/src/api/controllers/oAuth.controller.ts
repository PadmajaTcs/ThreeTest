import { APIRequestContext, APIResponse } from '@playwright/test';

export class OAuthController {
  private defaultScope: string = process.env.AZURE_SCOPE || 'api://cafb21fa-ec17-4598-b7a1-23d7e3213305/.default';

  constructor(readonly request: APIRequestContext,
    readonly url: string) {}

  async getAccessToken(): Promise<string> {
    if (!process.env.AZURE_CLIENT_ID || !process.env.AZURE_CLIENT_SECRET) {
      throw new Error('AZURE_CLIENT_ID or AZURE_CLIENT_SECRET environment variable is missing.');
    }

    const formData = new FormData();
    formData.append('grant_type', 'client_credentials');
    formData.append('client_id', process.env.AZURE_CLIENT_ID);
    formData.append('client_secret', process.env.AZURE_CLIENT_SECRET);
    formData.append('scope', this.defaultScope);

    const apiResponse: APIResponse = await this.request.post(this.url, {
      ignoreHTTPSErrors: true,
      form: formData,
    });

    if (!apiResponse.ok()) {
      const errorText = await apiResponse.text();
      throw new Error(`Failed to get access token: ${apiResponse.status()} - ${errorText}`);
    }

    const loginResponseJson: { access_token?: string } = await apiResponse.json();
    if (!loginResponseJson.access_token) {
      throw new Error('No access_token found in OAuth response.');
    }
    return loginResponseJson.access_token;
  }
}
