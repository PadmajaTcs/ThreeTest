%dw 2.0
output application/json

var status_flag = vars.eventQueryParams.'status_flag'

/*
 * 20250618 - ramya shenoy - initial file drafted for 103 AA+
 * 20250811 - ramya shenoy - updated logic for failure scenario
 */
---
{
	"objectName": "CEM_PaymentTerm__c",
	"externalIdName": "Id",
	"data": (if(status_flag == 'P') payload filter ((item, index) -> item.paymentTermId != null) map ((item, index) -> 
    {   
        "External_ID__c": item.paymentTermId as String,
        "Id": item.id,
        "CEM_GSMIntegrationStatus__c": "Successful" 
    })
    else
    (
    if(!isEmpty(payload filter ((item, index) -> item.objectType == 'XXWHO_CEM_AWARD_PAY_TERM_STG')))
    payload filter ((item, index) -> item.objectType == 'XXWHO_CEM_AWARD_PAY_TERM_STG') map ((item, index) -> 
    {   
        "Id": item.id,
        "CEM_GSMIntegrationStatus__c": "Error",
        "CEM_GSMIntegrationMessage__c":item.errorMessage
    })
    else 
    payload.id map((item, index) -> 
    {  
        "Id": item,
        "CEM_GSMIntegrationStatus__c": "Error",
        "CEM_GSMIntegrationMessage__c":"There is some error in award data"
    }))
    )
}