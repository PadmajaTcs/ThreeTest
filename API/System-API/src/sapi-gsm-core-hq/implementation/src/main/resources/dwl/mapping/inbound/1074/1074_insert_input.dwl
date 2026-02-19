%dw 2.0
output application/json
/*
	* 20250610 - ramya shenoy - initial file drafted for 1074
	* 20250730 - ramya shenoy - mapping update for installment number
	* 20250819 - ramya shenoy - updated field names
	* 20250822 - ramya shenoy - mapping update for installment start and end date
	* 20250911 - ramya shenoy - field name alignment with CEM change
	* 20250911 - ramya shenoy - mapping update as requested by CEM
	* 20250915 - ramya shenoy - updated mapping to handle the pooled award CR
	* 20250929 - sakshi chaurasia - mapping addition for instalment id in case of update
	* 20251015 - Paraschiv Marius - update the mapping for gsm award number
	* 20251015 - Paraschiv Marius - apply new change for created and updated by email
	* 20251015 - Paraschiv Marius - update the mapping regarding for last mail updated
	* 20251029 - Paraschiv Marius - adjust the mapping related to installment award date
	* 20251114 - Paraschiv Marius - update mapping regarding the event type with new case
	* 20251128 - Paraschiv Marius - update mapping data for installment start and end date
*/
var eventType = vars.eventQueryParams.eventType
import * from dw::core::Periods
---
payload map ((item, index) -> 
{
	"CEM_INTERFACE_ID": vars.batchId,
	"CREATED_BY_EMAIL": item.cemAwardR.CreatedBy.FederationIdentifier,
	"CREATION_DATE": ((item.createddate  as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
	"LAST_UPDATE_DATE": ((item.lastmodifieddate as DateTime {format: "yyyy-MM-dd'T'HH:mm:ss.SSSX"} >> 'CET') as String {format: "dd-MMM-yyyy HH:mm:ss"}),
	"LAST_UPDATED_BY_EMAIL": item.cemAwardR.CreatedBy.FederationIdentifier,
	"AWARD_NUMBER": item.cemAwardR.CEM_GSM_Award_Number__c,
	"INSTALLMENT_NUMBER": item.name,
	"DESCRIPTION": item.cemDescriptionC,
	"INSTALLMENT_START_DATE": max([item.cemAwardR.CEM_StartDate__c, item.cemTimeperiodR.StartDate__c]) as Date {format: "yyyy-MM-dd"} as String {"format": "dd-MMM-yyyy"},
	"INSTALLMENT_END_DATE": min([item.cemAwardR.CEM_EndDate__c, item.cemTimeperiodR.EndDate__c]) as Date {format: "yyyy-MM-dd"} as String {"format": "dd-MMM-yyyy"},
	"INSTALLMENT_CLOSE_DATE": if (!isBlank(item.cemAwardR.CEM_AwardClosedDate__c)) 
        item.cemAwardR.CEM_AwardClosedDate__c as Date {format: "yyyy-MM-dd"} as String {"format": "dd-MMM-yyyy"}
    else
        (item.cemAwardR.CEM_EndDate__c + years(5)) as Date {format: "yyyy-MM-dd"} as String {"format": "dd-MMM-yyyy"},
	"DIRECT_COST": item.cemAmountC as Number,
	"INSTALLMENT_CLASSIFICATION": if(item.cemRecordtypenameC == "General Program Costs") "General" else if(item.cemRecordtypenameC == "Program Support Costs") "PSC" else null,
	"PSC_RATE": item.cemAwardR.CEM_PscPercent__c,
	"EVENT_TYPE": if(item.externalIdC == null or eventType == "Create") "CREATE" else "UPDATE",
	"INSTALLMENT_ID" : if(eventType == "Update") item.externalIdC else null
})