import { APIRequestContext } from '@playwright/test';
import { BodyHeaders, RequiredHeaders } from '@interfaces/Headers';
import { getValidBodyHeaders } from '@data/bodyHeaders';
import { ServiceRequestEndpoint } from '@data/serviceEndpoint';
import { BmscheckProxyService } from '@api/services/bmscheckProxyService';
import { BaseController } from './base.controller';

export class SapiSalesforceCoreController extends BaseController {
  private bmscheckProxyService: BmscheckProxyService;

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
    this.registerChildController(this.bmscheckProxyService);
  }
  
  async getOnBmscheckProxy(bodyHeaders: BodyHeaders = getValidBodyHeaders()) {
    return await this.bmscheckProxyService.getOnBmscheckProxy(ServiceRequestEndpoint.sapiSalesforce,
      bodyHeaders);
  }
}
