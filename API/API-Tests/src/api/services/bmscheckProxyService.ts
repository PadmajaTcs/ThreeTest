import { APIRequestContext } from '@playwright/test';
import { BaseController } from '@api/controllers/base.controller';
import { WrapperController } from '@api/controllers/wrapper.controller';
import { getValidBodyHeaders } from '@data/bodyHeaders';
import { ServiceRequestEndpoint, MockServiceRequestEndpoint } from '@data/serviceEndpoint';
import { BodyHeaders, RequiredHeaders } from '@interfaces/Headers';
import { WrapperRequest } from '@interfaces/Wrapper';

export class BmscheckProxyService extends BaseController {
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

  async getOnBmscheckProxy(serviceName: ServiceRequestEndpoint,
    bodyHeaders: BodyHeaders = getValidBodyHeaders()) {
    const apiInfo: WrapperRequest = {
      name: serviceName,
      method: 'GET',
      path: '/bmscheck',
      queryparameters: {},
      body: {},
    };

    return await this.wrapper.sendProxyRequest(apiInfo, bodyHeaders);
  }

  async postOnBmscheckProxy(
    serviceName: MockServiceRequestEndpoint,
    endpointPath: string,
    bodyHeaders: BodyHeaders = getValidBodyHeaders()
  ) {
    const apiInfo: WrapperRequest = {
      name: serviceName,
      method: 'POST',
      path: endpointPath,
      queryparameters: {},
      body: {},
    };
    return await this.wrapper.sendProxyRequest(apiInfo, bodyHeaders);
  }
}