import http from 'k6/http';
import { group, check, sleep } from 'k6';
import { baseUrl, apiVersion } from '../../config.js';
import { allValidHeaders } from '../../data/headers.js';

const bmscheckUrl = `${baseUrl}/bms-wd-${apiVersion}/api/bmscheck`;
const unexchangeratesUrl = `${baseUrl}/bms-wd-${apiVersion}/api/UNexchangerates`;

export const options = {
  thresholds: {
    'group_duration{group:::BmscheckRequest}': ['p(95) < 15000'], 
    'group_duration{group:::UnexchangeratesRequest}': ['p(95) < 15000'], 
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
  
  group('UnexchangeratesRequest', function() {
    const response = http.get(unexchangeratesUrl, {
      headers: allValidHeaders
    });
    sleep(1);
    check(response, statusCheck);
  });
}
