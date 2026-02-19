%dw 2.0
output application/json
/*
 * 20250627 - ramya shenoy - initial file drafted for 1074
 * 20250730 - ramya shenoy - logic update
 * 20250915 - ramya shenoy - updated logic to handle pooled award CR
 */
var status_flag = if ( vars.gsmInboundResponse.statusFlag contains "P" ) "P" else "F"
var eventType = vars.eventType
---
{
	"awardData": (if ( status_flag == 'P' ) (if ( eventType == "Update" ) (vars.gsmInboundResponse map ((item, index) -> 
    {
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Successful"
	}))
	else
	(vars.gsmInboundResponse map ((item, index) -> 
    {
		"External_ID__c": item.installmentId,
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Successful"
	})))
    else
    vars.gsmInboundResponse map ((item, index) -> 
    {
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Error",
		"CEM_GSMIntegrationMessage__c": item.errorMessage
	}))
}
