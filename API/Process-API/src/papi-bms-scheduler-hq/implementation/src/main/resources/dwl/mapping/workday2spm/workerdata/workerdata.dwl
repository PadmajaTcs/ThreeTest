%dw 2.0
/*
 * INT126c - mapping file
 * 20250311 Aurelia - Created mapping file
 */
fun mapCompanyCode(companyCode) = companyCode match {
    case "WHO" -> "WHO"
    case "AI" -> "UNAIDS"
    case "CC" -> "UNICC"
    case "UT" -> "UNITAID"
    case "SH" -> "SHI"
    case "RC" -> "IARC"
    else -> null
}
output application/java
---
{
    "FirstName": payload.firstName,
    "Salutation": payload.title,
    "LastName": payload.lastName,
    "Middlename": payload.middleName,
    "Email": payload.email,
    "AvailableinSPM__c": true,
    "External_ID__c": if(!isEmpty(payload.personId)) ("SPM_" ++ (payload.personId as String default "")) else null,
    "Account": {
    	"External_ID__c": payload.spmExternalId
    },
    "Status__c": if (payload.currentlyActive == "true") "Active" else "Inactive",
    "Phone": payload.workPhoneNum,
    "MobilePhone": payload.workMobileNum,
    "SPM_Grade__c": payload.jobProfileCompGrade,
    "SPM_Role__r": {
    	"SPM_ExternalID__c": payload.jobId
    },
    "SPM_StartDate__c": payload.contrStartDate as Date default null,
    "SPM_EndDate__c": (if(!isEmpty(payload.separationDate)) payload.separationDate else payload.contrEndDate) as Date default null,
    "SPM_EmployeeNumber__c": payload.employeeNumber,
    "SPM_DutyStation__r": {
     	"SPM_ExternalID__c": payload.dutyStation
    },
    "OwningEntity__c": mapCompanyCode(payload.companyCode),
    "Owning_Application__c": "SPM"
}