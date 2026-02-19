/* eslint-disable playwright/no-conditional-in-test */
import { test, expect } from '@fixtures/apiFixtureV2';
import { BmsLogsService } from '@api/services/bmsLogsService';
import { BmsEnv, BmsVersion, serviceToBmsApiName } from '@utils/bmsLogsApiName';

const ENV = (process.env.ENV || 'DEV').toUpperCase();

test.skip(ENV !== 'DEV', 'BMS Logs ERROR Gate runs only on DEV');

test.describe(
  'BMS Util Logs ERROR Gate – Real API',
  { tag: ['@bms-logs', '@functional', '@v4'] },
  () => {
    const baseUrl = process.env.BMS_LOGS_BASE_URL || 'https://sandbox.apis.who.int';
    const envPath = process.env.BMS_LOGS_ENV_PATH || '/hq/dev';

    const clientId = process.env.CLIENT_ID;
    const clientSecret = process.env.CLIENT_SECRET;

    const explicitApiName = process.env.BMS_LOGS_API_NAME;

    const service = process.env.SERVICE;
    const env = ((process.env.ENV || 'dev').toLowerCase() as BmsEnv);
    const version = ((process.env.API_VERSION || 'v4').toLowerCase() as BmsVersion);

    const apiName =
      explicitApiName ||
      (service ? serviceToBmsApiName(service, { env, version, region: 'hq' }) : 'papi-salesforceevents-core-v4-hq-dev');

    test('returns 401 for invalid credentials', async ({ request }) => {
      const svc = new BmsLogsService(request);

      await expect(svc.fetchErrorLogs({
        baseUrl,
        envPath,
        apiName,
        clientId: 'wrong',
        clientSecret: 'wrong',
      })).rejects.toThrow(/401 Unauthorized:\s*Invalid client id or secret/i);
    });

    test('returns null when no ERROR logs exist (PASS)', async ({ request }) => {
      test.skip(!clientId || !clientSecret, 'CLIENT_ID/CLIENT_SECRET not set');

      const svc = new BmsLogsService(request);

      const result = await svc.fetchErrorLogs({
        baseUrl,
        envPath,
        apiName,
        clientId,
        clientSecret,
      });

      expect(result).toBeNull();
    });

    test('returns ERROR array when errors exist (structure)', async ({ request }) => {
      test.skip(!clientId || !clientSecret, 'CLIENT_ID/CLIENT_SECRET not set');

      const svc = new BmsLogsService(request);

      const result = await svc.fetchErrorLogs({
        baseUrl,
        envPath,
        apiName,
        clientId,
        clientSecret,
      });

      if (result === null) {
        test.skip(true, 'No ERROR logs returned (null)');
      }

      expect(Array.isArray(result)).toBe(true);
      for (const log of result!) {
        expect(log.logLevel).toBe('ERROR');
        expect(typeof log.timestamp).toBe('string');
        expect(typeof log.message).toBe('string');
      }
    });

    test('RELEASE GATE: fail pipeline if ERROR logs exist', async ({ request }) => {
      test.skip(!clientId || !clientSecret, 'CLIENT_ID/CLIENT_SECRET not set');

      const svc = new BmsLogsService(request);

      const result = await svc.fetchErrorLogs({
        baseUrl,
        envPath,
        apiName,
        clientId,
        clientSecret,
      });

      if (result !== null && result.length > 0) {
        console.log(`BMS ERROR GATE FAILED – ${result.length} ERROR log(s) found for ${apiName}`);
        result.slice(0, 3).forEach((l, i) =>
          console.log(`ERROR ${i + 1}: ${l.timestamp} - ${l.message.slice(0, 200)}`));
        throw new Error(`BMS ERROR GATE FAILED – ${result.length} ERROR log(s) found for ${apiName}`);
      }

      expect(result).toBeNull();
    });
  }
);
