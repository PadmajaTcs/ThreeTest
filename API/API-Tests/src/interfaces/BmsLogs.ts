export type BmsLogEntry = {
  timestamp: string;
  message: string;
  logLevel: 'ERROR' | string;
};

export type FetchErrorLogsArgs = {
  baseUrl: string;
  envPath: string;
  apiName: string;
  clientId?: string;
  clientSecret?: string;
};
