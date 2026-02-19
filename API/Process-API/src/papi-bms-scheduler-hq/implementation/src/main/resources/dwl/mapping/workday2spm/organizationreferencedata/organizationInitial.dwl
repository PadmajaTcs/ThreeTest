%dw 2.0
import * from dw::util::Coercions
output application/java
ns ns0 urn:com.workday/bsvc
---

 {
        Name: payload.Organization_Data.Name,
	  	CEM_Abbreviation__c: payload.Organization_Data.Organization_Code,
	  	CEM_BudgetCenter__c: toBoolean("FALSE"),
	  	CEM_DateFrom__c: payload.Organization_Data.Availibility_Date as Date default null,
	  	CEM_DateTo__c: payload.Organization_Data.Last_Updated_DateTime as Date default null,
	  	ParentId: null,
	  	CEM_Status__c: if (payload.Organization_Data.Inactive ~= 0) "Active" else "Inactive" ,
	  	Type: "Team",
		External_ID__c: payload.Organization_Data.External_IDs_Data.*ID filter ($."@System_ID" == "WD-I") map ($."__text") joinBy (""),
	  	CEM_LastEffectiveDate__c: payload.Organization_Data.Last_Updated_DateTime as Date default null,
	  	CEM_OrgPath__c: "WHO/SE/RGO/DAF/ASO/BMB",
//	  	CEM_WhoRegionalOffice__c: $.ns0#Organization_Data.ns0#Organization_Code,
		CEM_WhoRegionalOffice__c: null,
//	  	ePQS_OrganisationNameWHOInternal__c: payload.Organization_Data.Name,
	  	SPM_GeographicArea__c: ""
        }