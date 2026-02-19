%dw 2.0 
output application/json

var status_flag = vars.eventQueryParams.'status_flag'
var eventType = vars.eventQueryParams.eventType

/*
 * 20250618 - ramya shenoy - initial file drafted for 103 AA+
 * 20250811 - ramya shenoy - updated logic for failure scenario to send as array
 * 20250909 - ramya shenoy - updated dataweave for handling pooled award CR#4003
 * 20251030 - Paraschiv Marius - add new cem gsm award number in data mapping
 * 20251110 - Paraschiv Marius - update the mapping regarding cem award number
 */
---
{
	"objectName": "Award__c",
	"externalIdName": "Id",
	"data": if(status_flag == 'F') [ {   
        "Id": payload[0].id,
        "CEM_GSMIntegrationStatus__c": "Error",
        "CEM_GSMIntegrationMessage__c": if(!isEmpty(payload[0].errorMessage)) payload[0].errorMessage else "There is some error in payment term"
    }]
    else 
    ( payload map ((item, index) -> 
    {   
        ("External_ID__c": item.awardId as String) if(eventType == "CEM_Award_Creation"),
        "CEM_GSM_Award_Number__c": item.awardNumber,
        CEM_AwardNumber__c: item.awardNumber,
        "Id": item.id,
        "CEM_GSMIntegrationStatus__c": "Successful",
        CEM_GSMIntegrationMessage__c: ''
    }))
}