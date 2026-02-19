import { APIRequestContext } from '@playwright/test';
import { BaseController } from '@api/controllers/base.controller';
import { RequiredHeaders } from '@interfaces/Headers';

export class BmscheckService extends BaseController {
  constructor(
    requestContext: APIRequestContext,
    baseUrl: string,
    headers: RequiredHeaders
  ) {
    super(
      requestContext, baseUrl, headers
    );
  }

  async getOnBmscheck() {
    return await this.baseClient()
      .method('GET')
      .endpoint('/bmscheck')
      .send();
  }
}