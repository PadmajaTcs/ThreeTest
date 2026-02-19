import { APIRequestContext } from '@playwright/test';
import { BmsLogEntry, FetchErrorLogsArgs } from '@interfaces/BmsLogs';

export class BmsLogsService {
  constructor(private readonly request: APIRequestContext,
    private readonly defaultBaseUrl?: string) {}

  async fetchErrorLogs(args: FetchErrorLogsArgs): Promise<BmsLogEntry[] | null> {
    const baseUrl = (args.baseUrl || this.defaultBaseUrl || '').replace(/\/$/, '');
    const envPath = (args.envPath || '').replace(/\/$/, '');
    const apiName = args.apiName;

    if (!baseUrl) {throw new Error('BMS Logs: baseUrl is missing');}
    if (!envPath) {throw new Error('BMS Logs: envPath is missing');}
    if (!apiName) {throw new Error('BMS Logs: apiName is missing');}

    const url =
      `${baseUrl}${envPath}/bms-util-v4/api/logs` +
      `?apiName=${encodeURIComponent(apiName)}` +
      `&logLevel=ERROR`;

    const res = await this.request.get(url, {
      headers: {
        client_id: args.clientId ?? '',
        client_secret: args.clientSecret ?? '',
        Accept: 'application/json',
      },
    });

    const status = res.status();
    const text = await res.text().catch(() => '');

    if (status === 401) {
      let msg = 'Invalid client id or secret';
      try {
        const parsed = JSON.parse(text);
        if (parsed?.error) {msg = parsed.error;}
      } catch {
        // ignore
      }
      throw new Error(`401 Unauthorized: ${msg}`);
    }

    if (!res.ok()) {
      throw new Error(`HTTP ${status} ${res.statusText()} - ${text}`);
    }

    if (!text || text.trim() === '' || text.trim() === 'null') {
      return null;
    }

    const parsed = JSON.parse(text) as unknown;

    if (!Array.isArray(parsed)) {
      throw new Error(`Unexpected response (expected null or array) - ${text}`);
    }

    return parsed as BmsLogEntry[];
  }
}


