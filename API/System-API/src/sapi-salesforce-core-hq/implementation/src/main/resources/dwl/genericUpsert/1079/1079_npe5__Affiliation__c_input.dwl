%dw 2.0
output application/java
/*
 * 20250604 - purbayansaha-who - initial file drafted for INT-1079
 */
---
{
	"objectName": "npe5__Affiliation__c",
	"externalIdName": "SPM_ExternalID__c",
	"data": payload map {
		"npe5__Contact__r": {
			"External_ID__c": "SPM_" ++ $."personId"
		},
		"npe5__EndDate__c": ($."toDate"  as DateTime as String {format :'YYYY-MM-dd'}) as Date default null,
		"npe5__Organization__r": {
			"External_ID__c": "CEM_INT_" ++ $."majorOfficeId",
		},
		"npe5__StartDate__c": ($."fromDate" as DateTime as String {format :'YYYY-MM-dd'}) as Date default null,
		"RecordTypeId": $."recordTypeId",
		"SPM_Active__c": if ( $."invalidateFlag" == "N" ) true else false,
		"SPM_EntityID__c": $."entityId",
		"SPM_EntityName__c": $."entityName",
		"SPM_ExternalID__c": "GSM_" ++ $."doaId",
		"SPM_IntegrationStatus__c": "Successful",
		"SPM_RoleApprovalLevel__c": $."roleApprovalLevel"
	}
}