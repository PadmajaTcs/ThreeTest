%dw 2.0
/*
 * INT365-1 Temp - Aurelia Cadar - created organization mapping file
 * 20251211 - Aurelia - changed record type id mapping
 */
output application/java
---
{
        Name: payload.name,
        CEM_Abbreviation__c: payload.CEM_Abbreviation__c,
        CEM_BudgetCenter__c: payload.CEM_BudgetCenter__c as Boolean default null,
        CEM_DateFrom__c: payload.CEM_DateFrom__c as Date default null,
        CEM_DateTo__c: payload.CEM_DateTo__c as Date default null,
        Parent: {
        	External_ID__c: payload.ParentId
        },
        CEM_Status__c: payload.CEM_Status__c,
        Type: payload."Type",
        External_ID__c: payload.External_ID__c,
        CEM_LastEffectiveDate__c: payload.CEM_LastEffectiveDate__c as Date default null,
        CEM_OrgPath__c: payload.CEM_OrgPath__c,
        SPM_GeographicArea__r: {
        	SPM_ExternalID__c: payload.SPM_GeographicArea__c
        },
        RecordTypeId: payload.RecordTypeId,
        SPM_Location__c: payload.SPM_Location__c,
        SPM_AvailableInSPM__c: payload.SPM_AvailableInSPM__c as Boolean default null,
        AvailableInCEM__c: payload.AvailableInCEM__c as Boolean default null,
        SPM_CostCenter_External_ID__c: payload.SPM_CostCenter_External_ID__c,
        OwningEntity__c: payload.OwningEntity__c
}
