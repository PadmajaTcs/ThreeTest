import http from 'k6/http';
import { sleep } from 'k6';


//This is a Performance Example Test

export const options = {
  stages: [
    { duration: '10s', target: 15 },
    { duration: '20s', target: 15 },
    { duration: '10s', target: 0 },
  ],
  thresholds: {
    http_req_duration: ['p(95)<250'],
  },
};

export default function () {
  const res = http.get('https://sandbox.apis.who.int/hq/dev/gsmtospm-bms/api/v1/operationalrates/manual-triggering');
  sleep(1);
}
