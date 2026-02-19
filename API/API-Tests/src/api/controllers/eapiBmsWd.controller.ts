import { APIRequestContext } from '@playwright/test';
import { BmscheckService } from '@api/services/bmscheckService';
import { BaseController } from './base.controller';
import { RequiredHeaders } from '@interfaces/Headers';

export class EapiBmsWdController extends BaseController {
  private bmscheckService: BmscheckService;

  constructor(
    requestContext: APIRequestContext,
    baseUrl: string,
    private regularHeaders: RequiredHeaders
  ) {
    super(
      requestContext, baseUrl, regularHeaders
    );
    this.bmscheckService = new BmscheckService(
      requestContext, baseUrl, regularHeaders
    );
    this.registerChildController(this.bmscheckService);
  }

  async getOnBmscheck() {
    return await this.bmscheckService.getOnBmscheck();
  }
}