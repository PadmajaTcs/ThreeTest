import { APIRequestContext } from '@playwright/test';
import { BaseController } from '@api/controllers/base.controller';
import { WrapperController } from '@api/controllers/wrapper.controller';
import { getValidBodyHeaders } from '@data/bodyHeaders';
import { MockServiceRequestEndpoint } from '@data/serviceEndpoint';
import { BodyHeaders, RequiredHeaders } from '@interfaces/Headers';
import { WrapperRequest } from '@interfaces/Wrapper';

export class ProxyWrapperService extends BaseController {
  private wrapper: WrapperController;

  constructor(
    requestContext: APIRequestContext,
    baseUrl: string,
    headers: RequiredHeaders
  ) {
    super(
      requestContext, baseUrl, headers
    );
    this.wrapper = new WrapperController(
      requestContext, baseUrl, headers
    );
    this.registerChildController(this.wrapper);
  }

  async postProxyRequest(
    serviceName: MockServiceRequestEndpoint,
    endpointPath: string,
    queryparameters: Record<string, string>,
    bodyHeaders: BodyHeaders = getValidBodyHeaders()
  ) {
    const apiInfo: WrapperRequest = {
      name: serviceName,
      method: 'POST',
      path: endpointPath,
      queryparameters,
      body: {},
    };

    return this.wrapper.sendProxyRequest(apiInfo, bodyHeaders);
  }
}