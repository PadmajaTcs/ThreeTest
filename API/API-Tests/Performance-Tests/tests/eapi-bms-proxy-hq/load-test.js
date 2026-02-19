import http from 'k6/http';
import { check, group, sleep } from 'k6';
import { baseUrl, apiVersion } from '../../config.js';
import { allValidHeaders } from '../../data/headers.js';
import { authenticateUsingAzure } from '../../utils/auth.js';

const bmscheckUrl = `${baseUrl}/bms-proxy-${apiVersion}/api/bmscheck`;
const personUrl = `${baseUrl}/bms-proxy-${apiVersion}/api/person`;

export const options = {
  thresholds: {
    'group_duration{group:::BmscheckRequest}': ['p(95) < 15000'], 
    'group_duration{group:::CompensationgradesRequest}': ['p(95) < 15000'], 
    'group_duration{group:::PersonRequest}': ['p(95) < 15000'], 
    http_req_failed: ['rate<0.01'],
  },
  insecureSkipTLSVerify: true,
  scenarios: {
    loadTest: {
      executor: 'ramping-vus',
      startVUs: 0,
      stages: [
        { target: 10, duration: '30s' },
        { target: 10, duration: '1m' },
        { target: 0, duration: '30s' },
      ],
      gracefulRampDown: '10s',
    },
  },
};

export default function () {
  const accessToken = authenticateUsingAzure();
  const validAuthHeaders = Object.assign(
    {}, allValidHeaders, {
      Authorization: `Bearer ${accessToken}`,
    }
  );

  const statusCheck = {
    'status is 200': (r) => r.status === 200,
  };

  group('BmscheckRequest', function() {
    const response = http.get(bmscheckUrl, {
      headers: allValidHeaders
    });
    sleep(1);
    check(response, statusCheck);
  });

  group('PersonRequest', function() {
    let response = http.get(`${personUrl}?lastName=CARTON`, {
      headers: validAuthHeaders
    });
    sleep(1);
    check(response, statusCheck);
  });
}
