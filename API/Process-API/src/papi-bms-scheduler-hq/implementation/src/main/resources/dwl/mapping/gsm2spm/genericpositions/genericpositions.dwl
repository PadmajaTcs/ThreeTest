%dw 2.0
/*
 * INT366-1 Temp - Generic positions mapping file
 * 20250722 Aurelia - Created mapping file
 * 20250725 - Aurelia Cadar - updated SPM_FirstLevel_Supervisor_OrgUnit__c mapping
 */
output application/java
---
{
	Name: payload.Name,
	SPM_Role__r: {
    	SPM_ExternalID__c: payload.SPM_Role__c
    },
    SPM_Grade__c: payload.SPM_Grade__c,
    SPM_DutyStation__r: {
     	SPM_ExternalID__c: payload.SPM_DutyStation__c
    },
    SPM_FTE__c: payload.SPM_FTE__c,
    SPM_DayRate__c: payload.SPM_DayRate__c,
    SPM_Description__c: payload.SPM_Description__c,
    SPM_ContractType__c: payload.SPM_ContractType__c,
    SPM_PositionNumber__c: payload.SPM_PositionNumber__c,
    SPM_OccupancyStatus__c: payload.SPM_OccupancyStatus__c,
    SPM_Manager1__r: {
    	SPM_ExternalID__c: payload.SPM_Manager1__c
    },
    SPM_Manager2__c: payload.SPM_Manager2__c,
    SPM_PrimaryIncumbant__r: {
    	External_ID__c: payload.SPM_PrimaryIncumbant__c
    },
    SPM_SecondLevelSupervisor__r: {
    	SPM_ExternalID__c: payload.SPM_SecondLevelSupervisor__c
    },
    SPM_TeamUnit1__r: {
    	External_ID__c: payload.SPM_TeamUnit1__c
    },
    SPM_TeamUnit2__c: payload.SPM_TeamUnit2__c,
    SPM_ExternalID__c: payload.SPM_ExternalID__c,
    SPM_FirstLevel_Supervisor_OrgUnit__r: {
    	External_ID__c: payload.SPM_FirstLevel_Supervisor_OrgUnit__c
    }
}
