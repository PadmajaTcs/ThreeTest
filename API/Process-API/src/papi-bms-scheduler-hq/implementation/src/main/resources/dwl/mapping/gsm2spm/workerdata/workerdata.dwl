%dw 2.0
/*
 * INT126c Temp - mapping file
 * 20250701 Aurelia - Created mapping file
 * 20250715 Aurelia - Fixed date fields
 * 20251205 - Aurelia - Changed SPM Account mapping
 */
output application/java
---
{
    "FirstName": payload.FirstName,
    "Salutation": payload.Salutation,
    "LastName": payload.LastName,
    "Middlename": payload.Middlename,
    "Email": payload.Email,
    "AvailableinSPM__c": true,
    "External_ID__c": payload.External_ID__c,
    "Account": {
    	"External_ID__c": payload.Accountid
    },
    "Status__c": payload.Status__c,
    "MobilePhone": payload.MobilePhone,
    "SPM_Grade__c": payload.Grade,
    "SPM_Role__r": {
    	"SPM_ExternalID__c": payload.SPM_Role__c
    },
    "SPM_StartDate__c": payload.SPM_StartDate__c as Date default null,
    "SPM_EndDate__c": payload.SPM_EndDate__c as Date default null,
    "SPM_EmployeeNumber__c": payload.SPM_EmployeeNumber__c,
    "SPM_DutyStation__r": {
     	"SPM_ExternalID__c": payload.SPM_DutyStation__c
    },
    "OwningEntity__c": payload.OwningEntity__c,
    "Owning_Application__c": payload.Owning_Application__c default "SPM"
}