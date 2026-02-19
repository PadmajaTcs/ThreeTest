%dw 2.0
output application/json
/*
 * 20250625 - ramya shenoy - initial file drafted for 103 AA+
 * 20250730 - ramya shenoy - logic update
 * 20250909 - ramya shenoy - updated dataweave to handle pooled award CR#4003
 */
var status_flag = if(vars.gsmInboundResponse.statusFlag contains "P") "P" else "F"
var paymentId = vars.paymentId
var eventType = vars.eventType
---
{
	"awardData": (if ( status_flag == 'F' ) vars.gsmInboundResponse filter ((item, index) -> item.objectType == 'XXWHO_CEM_AWARD_CREATION_STG') map ((item, index) -> 
    {
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Error",
		"CEM_GSMIntegrationMessage__c": item.errorMessage
	})
     else(if ( eventType == "CEM_Award_Update" ) {
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Successful"
	}
        else 
    (vars.gsmInboundResponse filter ((item, index) -> item.awardId != null) map ((item, index) -> 
    {
		"External_ID__c": item.awardId as String,
		"Id": vars.id,
		"CEM_GSMIntegrationStatus__c": "Successful"
	})))),
	"paymentTermData": ((if ( status_flag == 'P' ) vars.gsmInboundResponse filter ((item, index) -> item.paymentTermId != null) map ((item, index) -> 
    {
		"External_ID__c": item.paymentTermId as String,
		"Id": paymentId[index],
		"CEM_GSMIntegrationStatus__c": "Successful"
	})
    else
    vars.gsmInboundResponse filter ((item, index) -> item.objectType == 'XXWHO_CEM_AWARD_PAY_TERM_STG') map ((item, index) -> 
    {
		"Id": paymentId[index],
		"CEM_GSMIntegrationStatus__c": "Error",
		"CEM_GSMIntegrationMessage__c": item.errorMessage
	})))
}