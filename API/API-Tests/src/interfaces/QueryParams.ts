type QueryParamValue = string | number | boolean | (string | number | boolean | unknown)[] | undefined;

export type QueryParams = Record<string, QueryParamValue> | string;
