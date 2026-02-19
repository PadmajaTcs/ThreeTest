import { APIRequestContext } from '@playwright/test';
import { WrapperRequest } from '@interfaces/Wrapper';
import { BaseController } from './base.controller';
import { BodyHeaders, RequiredHeaders } from '@interfaces/Headers';

export class WrapperController extends BaseController {
  constructor(
    requestContext: APIRequestContext,
    baseUrl: string,
    headers: RequiredHeaders
  ) {
    super(
      requestContext, baseUrl, headers
    );
  }

  async sendProxyRequest(apiInfo: WrapperRequest,
    bodyHeaders: BodyHeaders) {
    const payload = {
      credentials: {
        client_id: bodyHeaders.client_id,
        client_secret: bodyHeaders.client_secret,
        client_name: bodyHeaders.client_name,
      },
      api: {
        ...apiInfo,
        correlationid: bodyHeaders.correlationid,
      },
    };

    return await this.baseClient()
      .method('POST')
      .endpoint('/wrapper')
      .body(payload)
      .send();
  }
}