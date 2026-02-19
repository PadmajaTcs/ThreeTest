%dw 2.0
output application/java

import last from dw::core::Strings

---
{
	"SPM_ExternalID__c": 		payload.DOA_ID as String,
   	"SPM_EntityID__c": 			payload.ENTITY_ID,
	"SPM_EntityName__c": 		payload.ENTITY_NAME,
	"npe5__Organization__c": 	payload.MAJOR_OFFICE_NAME,	//Lookup Account
	"npe5__Contact__c": 		payload.PERSON_ID, //"AccInt_" ++ payload.PERSON_ID as String default null,		//Lookup Contact
	"SPM_RoleApprovalLevel__c": if(payload.ROLE_NAME == 'Compliance Role') payload.ROLE_NAME 
		else payload.ROLE_NAME  as String last 1,
	"npe5__StartDate__c": 		payload.FROM_DATE as Date default null,
	"npe5__EndDate__c": 		payload.TO_DATE as Date default null,
	"SPM_Active__c": 			payload.INVALIDATE_FLAG == 'Y'
}