%dw 2.0
output application/java

import * from dwl::commons::gsm2spm::SalesforceCommons

---
{
  	SPM_ExternalID__c: payload.USER_ROW_ID as String,
  	SPM_StartDate__c: payload.EFFECTIVE_START_DATE as Date,
    SPM_EndDate__c: normalizeSpmDate(payload.EFFECTIVE_END_DATE),
    SPM_Active__c:((payload.EFFECTIVE_START_DATE as Date) < now() as Date) and (payload.EFFECTIVE_END_DATE as Date > now() as Date),
    Name: payload.DUTY_STATION_NAME default "",
    ampi__Parent_Geographical_Area__c: payload.COUNTRY_CODE,
    ampi__Type__c: "Duty Station"
}