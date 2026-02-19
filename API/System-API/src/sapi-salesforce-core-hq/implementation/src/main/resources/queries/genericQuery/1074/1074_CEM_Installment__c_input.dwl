/*
* 20250819 - ramya shenoy - initial file drafted for 1074
* 20250822 - ramya shenoy - Updated query by adding new fields
* 20250911 - ramya shenoy - aligning the field name with CEM change and query update requested by CEM for email fields
* 20251015 - Marius Paraschiv - update the soql query for gsm award number
* 20251015 - Marius Paraschiv - apply new change regarding soql request for some fields
* 20251128 - Marius Paraschiv - apply new change regarding soql for start and end time period
*/
"SELECT
Id,
CEM_Number__c,
Name,
External_ID__c,
CEM_Description__c,
CEM_Award__r.CEM_GSM_Award_Number__c,
CEM_TimePeriod__r.StartDate__c,
CEM_TimePeriod__r.EndDate__c,
CEM_Award__r.CEM_StartDate__c,
CEM_Award__r.CEM_EndDate__c,
CEM_Award__r.CEM_AwardClosedDate__c,
CEM_RecordTypeName__c,
CEM_Award__r.CreatedBy.FederationIdentifier,
CreatedDate,
LastModifiedDate,
CEM_Award__r.LastModifiedBy.FederationIdentifier,
CEM_Award__r.CEM_PscPercent__c,
CEM_Amount__c,
CEM_GSMIntegrationLastUpdated__c,
CEM_GSMIntegrationMessage__c,
CEM_GSMIntegrationStatus__c
FROM CEM_Installment__c
WHERE Id = :id"