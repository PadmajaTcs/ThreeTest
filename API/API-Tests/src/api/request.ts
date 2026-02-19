import { APIRequestContext } from '@playwright/test';
import { TIMEOUTS } from '@data/timeouts';
import { FetchHeaders, Headers } from '@interfaces/Headers';
import { QueryParams } from '@interfaces/QueryParams';
import { convertQueryParamsToURLSearchParams, filterUndefinedHeaders } from '@utils/request-filtering';

interface RequestOptions {
  baseUrl?: string;
  method?: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE';
  endpoint?: string;
  headers?: FetchHeaders;
  params?: URLSearchParams | string; 
  data?: any;
  timeout?: number;
}

export class PlaywrightRequest {
  protected options: RequestOptions = {};

  constructor(readonly request: APIRequestContext, baseUrl: string) {
    this.options.baseUrl = baseUrl;
  }

  method(method: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE') {
    this.options.method = method;
    return this;
  }

  endpoint(endpoint: string) {
    this.options.endpoint = endpoint;
    return this;
  }

  headers(headers: Headers) {
    this.options.headers = filterUndefinedHeaders(headers);
    return this;
  }

  searchParams(queryParams: QueryParams) {
    this.options.params = convertQueryParamsToURLSearchParams(queryParams);
    return this;
  }

  body(body: any) {
    this.options.data = body;
    return this;
  }

  timeout(timeout: number) {
    this.options.timeout = timeout;
    return this;
  }

  async send() {
    const timeout = this.options.timeout ?? TIMEOUTS.OneMinute;

    const fetchOptions = {
      ...this.options,
      ignoreHTTPSErrors: true,
      timeout,
      maxRedirects: 0
    };

    const response = await this.request.fetch(`${this.options.baseUrl}${this.options.endpoint}`,
      fetchOptions);
    return response;
  }
}
