%dw 2.0
output application/json
/*
 * 20250625 - ramya shenoy - initial file drafted for 103 AA+
 * 20250730 - ramya shenoy - logic update
 */
var status_flag = if(vars.gsmInboundResponse.statusFlag contains "P") "P" else "F"
var paymentId = vars.paymentId
---
{
	"paymentTermData": ((if(status_flag == 'P') vars.gsmInboundResponse filter ((item, index) -> item.paymentTermId != null) map ((item, index) -> 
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
        "CEM_GSMIntegrationMessage__c":item.errorMessage
    })))
}