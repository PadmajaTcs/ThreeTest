%dw 2.0
/*
 * INT341b - mapping file
 */
output application/java
---
{
    SPM_CityID__c: payload.cityId,
    SPM_Country__c: (vars.spmCountries filter (item) -> item.SPM_CountryCode__c == payload.countryCode)[0].Id,
    Name: payload.cityName,
    SPM_OriginalName__c: payload.originalName,
    SPM_SubdivisionName__c: payload.subdivisionName,
    SPM_StatusCode__c: if(!isEmpty(payload.statusCode)) (payload.statusCode as String) else null,
    SPM_CityLocation__latitude__s: payload.latitude,
    SPM_CityLocation__longitude__s: payload.longitude,
    SPM_PhraseAreaId__c: payload.phaseAreaId,
    SPM_Active__c: payload.active,
    SPM_EnabledFlag__c: payload.active,
    SPM_ExternalID__c: if(!isEmpty(payload.cityId)) (payload.cityId as String) else null,
    SPM_IntegrationStatus__c: "Successful"
}
