import http from 'k6/http';
import { group, check, sleep } from 'k6';
import { baseUrl, apiVersion } from '../../config.js';
import { allValidProxyHeaders } from '../../data/headers.js';
import { createPayload } from '../../utils/apiHelpers.js';

const wrapperUrl = `${baseUrl}/bms-wd-${apiVersion}/api/wrapper`;
let apiInfo = {
  name: 'papi-bms-core',
  method: 'GET',
  path: null,
  queryparameters: {},
  body: {},
};

export const options = {
  thresholds: {
    'group_duration{group:::BmscheckRequest}': ['p(95) < 15000'], 
    'group_duration{group:::UnexchangeratesRequest}': ['p(95) < 15000'], 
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
  const statusCheck = {
    'status is 200': (r) => r.status === 200,
  };
  const bodyMessageCheck = {
    'message is "Success"': (r) => r.json().message === 'Success',
  };

  group('BmscheckRequest', function() {
    apiInfo.path = '/bmscheck';
    const payload = createPayload(apiInfo);
    const response = http.post(
      wrapperUrl, JSON.stringify(payload), {
        headers: allValidProxyHeaders
      }
    );
    sleep(1);
    check(response, bodyMessageCheck);
    check(response, statusCheck);
  });
  
  group('UnexchangeratesRequest', function() {
    apiInfo.path = '/UNexchangerates';
    const payload = createPayload(apiInfo);
    const response = http.post(
      wrapperUrl, JSON.stringify(payload), {
        headers: allValidProxyHeaders
      }
    );
    sleep(1);
    check(response, bodyMessageCheck);
    check(response, statusCheck);
  });

  group('PersonRequest', function() {
    apiInfo.path = '/person';
    apiInfo.queryparameters = {
      lastName: 'CARTON',
    };
    let payload = createPayload(apiInfo);
    let response = http.post(
      wrapperUrl, JSON.stringify(payload), {
        headers: allValidProxyHeaders
      }
    );
    sleep(1);
    check(response, bodyMessageCheck);
    check(response, statusCheck);
  });
}
