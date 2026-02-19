%dw 2.0
output application/java
/*
 * 20250609 - purbayan saha - initial file drafted for INT-327bAA+
 */
---
{
	"objectName": "SPM_Supplier__c",
	"externalIdName": "SPM_ExternalID__c",
	"data": payload map {
		"SPM_Supplier_Email__c": $."email.value",
		"SPM_Inactive__c": if ($."active" == false) true else false,
		"SPM_BizEntity_StatusVal_ID__c": if ($."active" == true) "ACTIVE" else "INACTIVE",
		"SPM_Supplier_Name__c": ($."name.familyName" default "") ++ ($."name.givenName" default "") ++ ($."name.middleName" default ""),
		"SPM_Supplier_ID__c": $."employeeNumber",
		"SPM_ExternalID__c": $."id",
		"SPM_IntegrationStatus__c": "Successful",
		"Name": ($."name.familyName" default "") ++ ($."name.givenName" default "")
	}
}