export interface WrapperRequest {
  name: string;
  method: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE';
  path: string;
  queryparameters?: Record<string, any>;
  body?: Record<string, any>;
}
