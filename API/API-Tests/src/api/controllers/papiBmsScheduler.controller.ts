import { APIRequestContext } from '@playwright/test';
import { BodyHeaders, RequiredHeaders } from '@interfaces/Headers';
import { getValidBodyHeaders } from '@data/bodyHeaders';
import { ServiceRequestEndpoint, MockServiceRequestEndpoint } from '@data/serviceEndpoint';
import { BmscheckProxyService } from '@api/services/bmscheckProxyService';
import { BaseController } from './base.controller';
import { ProxyWrapperService } from '@api/services/proxy/proxyWrapperService';

export class PapiBmsSchedulerController extends BaseController {
  private bmscheckProxyService: BmscheckProxyService;
  private proxyWrapperService: ProxyWrapperService;

  constructor(
    requestContext: APIRequestContext,
    baseUrl: string,
    headers: RequiredHeaders
  ) {
    super(
      requestContext, baseUrl, headers
    );
    this.bmscheckProxyService = new BmscheckProxyService(
      requestContext,
      baseUrl,
      headers
    );

    this.proxyWrapperService = new ProxyWrapperService(
      requestContext,
      baseUrl,
      headers
    );

    this.registerChildController(this.bmscheckProxyService);
    this.registerChildController(this.proxyWrapperService);
  }
  
  async getOnBmscheckProxy(bodyHeaders: BodyHeaders = getValidBodyHeaders()) {
    return await this.bmscheckProxyService.getOnBmscheckProxy(ServiceRequestEndpoint.papiBmsScheduler,
      bodyHeaders);
  }

  async postSchedulerProxy(
    endpointPath: string,
    queryParameters: Record<string, string> = {},
    bodyHeaders: BodyHeaders = getValidBodyHeaders()
  ) {
    return await this.proxyWrapperService.postProxyRequest(
      MockServiceRequestEndpoint.papiBmsScheduler,
      endpointPath,
      queryParameters,
      bodyHeaders
    );
  }
}
