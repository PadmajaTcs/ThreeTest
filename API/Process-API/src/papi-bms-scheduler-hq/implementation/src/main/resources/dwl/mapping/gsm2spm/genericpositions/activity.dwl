%dw 2.0
/*
 * INT366-1 Temp - Activity mapping file
 * 20250722 Aurelia - Created mapping file
 * 20251203 Aurelia - Fixed mapping
 * 20251210 Aurelia - New fields
 */
output application/java
---
{
	SPM_Position__r: {
    	SPM_ExternalID__c: payload.SPM_ExternalID__c
    },
    Id: payload.ActivityId,
    SPM_PositionStatus__c: payload.SPM_OccupancyStatus__c,
    SPM_OccupantName__r: {
    	External_ID__c: payload.SPM_PrimaryIncumbant__c
    }
}