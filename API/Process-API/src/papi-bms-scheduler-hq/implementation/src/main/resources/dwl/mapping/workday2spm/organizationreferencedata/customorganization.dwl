	%dw 2.0
import * from dw::util::Coercions
output application/java
ns wd urn:com.workday.report/CR_INT175_Duty_Stations
---

 {
        Name: payload.Organization_by_Name,
	  	//ampi__Parent_Geographical_Area__c: payload.Region,
	  	ampi__Parent_Geographical_Area__r:{
			//SPM_ExternalID__c: substring(payload.CountryName, 0, 3) ++" "++ substring(payload.CountryName, 4, 9)
		//SPM_ExternalID__c: payload.Organization_by_ID replace "_" with(" ")
		SPM_ExternalID__c: payload.CountryCode
			
		},
	  	ampi__Type__c: payload.Type,
	  	SPM_EndDate__c: payload.Last_Functionally_Updated as Date default null,
	  	SPM_StartDate__c: payload.Availability_Date as Date default null,
	  	SPM_Active__c: if (payload.Inactive ~= 0) toBoolean("TRUE") else toBoolean("FALSE"),
	  	SPM_ExternalID__c: payload.Organization_by_ID
        }