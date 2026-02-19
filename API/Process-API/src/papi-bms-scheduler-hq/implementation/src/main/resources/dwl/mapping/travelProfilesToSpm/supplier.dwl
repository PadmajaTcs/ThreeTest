%dw 2.0
/*
 * INT327b - mapping file
 * 20251008 - Aurelia - Created mapping
 */
import first from dw::core::Strings
output application/java
---
{
		"SPM_Supplier_Email__c": payload."email.value",
		"SPM_Inactive__c": if (payload."active" == false) true else false,
		"SPM_BizEntity_StatusVal_ID__c": if (payload."active" == true) "ACTIVE" else "INACTIVE",
		"SPM_Supplier_Name__c": (payload."name.familyName" default "") ++ (payload."name.givenName" default "") ++ (payload."name.middleName" default ""),
		"SPM_Supplier_ID__c": payload."employeeNumber",
		"SPM_ExternalID__c": payload."id",
		"SPM_IntegrationStatus__c": "Successful",
		"Name": (payload."name.familyName" default "") ++ (payload."name.givenName" default "")
}