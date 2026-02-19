%dw 2.0
import first from dw::core::Strings
/*
 * INT341b - mapping file
 */
output application/java
---
{
    SPM_CountryCode__c: payload.countryCode,
    SPM_CountryShortName__c: payload.shortName,
    Name: payload.shortName first 80,
    SPM_CountryLongName__c: payload.longName,
    SPM_UNLOCodeName__c: payload.unloCodeName,
    SPM_UNCode3__c: payload.uNCode3,
    SPM_DSSCode3__c: payload.dSSCode3,
    SPM_ISOCode2__c: payload.isoCode2,
    SPM_ISOCode3__c: payload.isoCode3,
    SPM_CountryLocation__latitude__s: payload.latitude,
    SPM_CountryLocation__longitude__s: payload.longitude,
    SPM_StatusID__c: payload.statusId,
    SPM_Active__c: payload.active,
    SPM_EnabledFlag__c: payload.active,
    SPM_ExternalID__c: payload.countryCode,
    SPM_IntegrationStatus__c: "Successful"
}
