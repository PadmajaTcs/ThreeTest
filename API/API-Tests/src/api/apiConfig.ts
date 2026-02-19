export class ApiConfig {
  readonly baseApiUrl: string = `${process.env.API_URL}`;
  readonly apiVersion: string = `${process.env.API_VERSION}` || 'v3';
  readonly prefixUrl: string = 'api';
  readonly oAuthUrl: string = `https://login.microsoftonline.com/f610c0b7-bd24-4b39-810b-3dc280afb590/oauth2/v2.0/token`;
  readonly bmsProxyUrl: string = `${this.baseApiUrl}/bms-proxy-${this.apiVersion}/${this.prefixUrl}`;
  readonly bmsWdUrl: string = `${this.baseApiUrl}/bms-wd-${this.apiVersion}/${this.prefixUrl}`;
}