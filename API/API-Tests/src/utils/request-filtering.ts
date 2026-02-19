import { FetchHeaders, Headers } from '@interfaces/Headers';
import { QueryParams } from '@interfaces/QueryParams';

export function filterUndefinedHeaders(headers: Headers): FetchHeaders {
  return Object.entries(headers).reduce((acc, [key, value]) => {
    if (value !== undefined) {
      acc[key] = value;
    }
    return acc;
  }, {} as FetchHeaders);
}

export function convertQueryParamsToURLSearchParams(queryParams: QueryParams): URLSearchParams {
  const searchParams = new URLSearchParams();

  for (const [key, value] of Object.entries(queryParams)) {
    if (value !== undefined) {
      if (Array.isArray(value)) {
        for (const item of value) {
          searchParams.append(key, String(item));
        }
      } else {
        searchParams.append(key, String(value));
      }
    }
  }

  return searchParams;
}
