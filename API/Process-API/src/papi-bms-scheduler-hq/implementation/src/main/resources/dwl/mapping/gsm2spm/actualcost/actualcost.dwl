%dw 2.0
output application/java

import last from dw::core::Strings
import * from dwl::commons::gsm2spm::SalesforceCommons

---
{
	"SPM_GeographicArea__c": 		normalizeSpmStringValue(payload.DUTY_STATION_NAME), //Lookup Duty Station by name
	"SPM_Grade__c": 				payload.GRADE,
	"SPM_StandardCost__c": 			payload.STANDARD_COST,
	"SPM_ExternalID__c": 			payload.USER_COLUMN_INSTANCE_ID as String,
	
	
	//Hardcoded value: 
	// - Mandatory
	// - Missing mapping info
	"SPM_TimePeriod__c": 			"a2d7a0000016EftAAE",
	
	
	//Missing in Salesforce
	
	//"SPM_ContractNature__c": 		payload.ENTITY_NAME,
   	//"SPM_StartDate__c": 			payload.EFFECTIVE_START_DATEas Date default null,
	//"SPM_EndDate__c": 			payload.EFFECTIVE_END_DATE as Date default null,
}