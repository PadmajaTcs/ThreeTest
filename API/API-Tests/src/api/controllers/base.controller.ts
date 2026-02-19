import { APIRequestContext } from '@playwright/test';
import { PlaywrightRequest } from '../request';
import { Headers } from '@interfaces/Headers';
import { filterUndefinedHeaders } from '@utils/request-filtering';
import { QueryParams } from '@interfaces/QueryParams';

export abstract class BaseController {
  protected requestContext: APIRequestContext;
  protected baseUrl: string;
  protected headers: Headers;
  private childControllers: BaseController[] = [];

  constructor(
    requestContext: APIRequestContext, 
    baseUrl: string, 
    headers: Headers
  ) {
    this.requestContext = requestContext;
    this.baseUrl = baseUrl;
    this.headers = { ...headers };
  }

  public withHeaders(headers: Headers): this {
    this.headers = { ...this.headers, ...headers };
    this.headers = filterUndefinedHeaders(this.headers);
    for (const child of this.childControllers) {
      child.withHeaders(headers);
    }
    return this;
  }

  public clearHeaders() {
    this.headers = {};
    for (const child of this.childControllers) {
      child.clearHeaders();
    }
    return this;
  }

  public setBaseUrl(newBaseUrl: string): this {
    this.baseUrl = newBaseUrl;
    for (const child of this.childControllers) {
      child.setBaseUrl(newBaseUrl);
    }
    return this;
  }

  public getBaseUrl(): string {
    return this.baseUrl;
  }

  protected registerChildController(child: BaseController): void {
    this.childControllers.push(child);
  }

  protected baseClient(): PlaywrightRequest {
    const apiRequest = new PlaywrightRequest(this.requestContext, this.baseUrl);
    apiRequest.headers(this.headers);
    return apiRequest;
  }

  async getOn(endpoint: string, queryParams: QueryParams) {
    const client = this.baseClient().method('GET').endpoint(endpoint).headers(this.headers);
    if (queryParams !== '') {
      client.searchParams(queryParams);
    }
    return await client.send();
  }
}