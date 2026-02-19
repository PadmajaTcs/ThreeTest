export type FetchHeaders = Record<string, string>;

export type Headers = Record<string, string | undefined>;

export interface BaseAuthHeaders {
  client_id?: string;
  client_secret?: string;
}

export interface RequiredHeaders extends BaseAuthHeaders, Headers {
  'x-correlation-id'?: string;
}

export interface BodyHeaders extends Omit<BaseAuthHeaders, 'client_id' | 'client_secret'> {
  client_id: string;
  client_secret: string;
  correlationid: string;
  client_name: string;
  service_endpoint?: string;
}

export interface AuthHeaders extends RequiredHeaders {
  Authorization?: string;
}
