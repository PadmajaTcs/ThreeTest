import { test as baseTest } from '@playwright/test';
import { ApiClient } from '@api/client';
import { randomUUID } from 'crypto';
import { HeaderScenario } from '@interfaces/Scenarios';

type Headers = Record<string, string | undefined>;

const test = baseTest.extend<{
  apiClient: ApiClient;
  correlationId: () => string;
  headerScenario: HeaderScenario;
  headersWithUniqueCorrelationId: Headers;
    }>({
      apiClient: async ({ request }, use) => {
        await use(new ApiClient(request));
      },
      correlationId: async ({}, use) => {
        await use(() => randomUUID());
      },
      headerScenario: [{} as HeaderScenario, { option: true }],
      headersWithUniqueCorrelationId: async ({ headerScenario, correlationId }, use) => {
        const headers = { ...headerScenario.headers };
        if (headerScenario.generateCorrelationId) {
          headers['x-correlation-id'] = correlationId();
        }
        await use(headers);
      },
    });

export { expect } from '@playwright/test';
export { test };
