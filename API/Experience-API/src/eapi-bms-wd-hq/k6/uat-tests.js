import http from 'k6/http';
import { check } from 'k6';
import { Rate } from 'k6/metrics';
import { randomIntBetween } from 'https://jslib.k6.io/k6-utils/1.2.0/index.js';
import { group } from 'k6';
import { metrics } from "k6";

//Configurations
const endpointPerson = '/person?lastName=AHMED&org=994';    
const endpointOrg = '/org?structure=WHO/HQ/HSE/HEA&level=4';   
const baseUrl = 'https://sandbox.apis.who.int/hq/uat/bms-wd/api/v1';
const clientId = __ENV.CLIENT_ID;
const clientSecret = __ENV.CLIENT_SECRET;
const corrID = 'k6-TESTS-'.concat(randomIntBetween(1,1000)); 
const urlPerson = baseUrl.concat(endpointPerson);
const urlOrg = baseUrl.concat(endpointOrg);


export const options = {
  thresholds: {
    'group_duration{group:::PersonRequest}': ['p(100) < 15000'],  // 100% of requests must finish within 15000ms.
    'group_duration{group:::OrgRequest}': ['p(99) < 15000'],      // 99% of requests must finish within 15000ms.
  },
  vus: 5,															// number of Virtual Users
  duration: '10s',										// test duration
};


export default function () {

	const params = {
    headers: {
		  client_id: clientId,
		  client_secret: clientSecret,
		  'x-correlation-id': corrID,
    },
  };
  const answerCheck = {
    'status is 200': (r) => r.status === 200,
  };

  group ('PersonRequest', function(){
      const responsePerson = http.get(urlPerson,params);
      check(responsePerson,answerCheck);
      });
  group ('OrgRequest', function(){
      const responseOrg = http.get(urlOrg,params);
      check(responseOrg, answerCheck);
      });
	
}
 
