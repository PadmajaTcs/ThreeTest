%dw 2.0
output application/java

import last from dw::core::Strings
import * from dwl::commons::gsm2spm::SalesforceCommons

---
{
	SPM_ExternalID__c: 		payload.PERSON_ID as String,
	SPM_EmployeeNumber__c: 	payload."Staff Number",
	Salutation: 			payload.TITLE,
	FirstName: 				normalizeSpmStringValue(payload.FIRST_NAME),	
	LastName: 				normalizeSpmStringValue(payload.LAST_NAME),	
	Email: 					payload.EMAIL_ADDRESS,
	Phone: 					payload."PHONE NUM",
	AccountId: 				payload.ORGANIZATION_ID as String default null,					//Lookup Account
	SPM_Grade__c: 			payload.Grade,
	SPM_StartDate__c: 		payload.EFFECTIVE_START_DATE as Date,
	SPM_EndDate__c: 		normalizeSpmDate(payload.EFFECTIVE_END_DATE),
		
	SPM_DutyStation__c: 	normalizeSpmStringValue(payload."Official Duty Station"),		//Lookup Duty Station by name
	FTE__c: 				payload.FTE * 100 as String ++ '%',			
	
	// Hardcoded from mapping
	SPM_Contract_Type__c: 	"Staff",
	ePQS_RecordStatus__c: 	"Active",
	AvailableInSPM__c: 		true,
	
	
	//How to map?
	//	SPM_Role__c:
	

}