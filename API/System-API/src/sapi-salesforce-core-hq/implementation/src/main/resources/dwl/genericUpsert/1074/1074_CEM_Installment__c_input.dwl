%dw 2.0
output application/json
/*
 * 20250604 - ramya shenoy - initial file drafted for 1074
 * 20250714 - ramya shenoy - updated dataweave to pass the specific fields based on the status flag
 * 20250915 - ramya shenoy - updated dataweave to handle the pooled award CR
 */
var status_flag = vars.eventQueryParams.'status_flag'
var eventType = vars.eventQueryParams.eventType
---
{
    "objectName": "CEM_Installment__c",
    "externalIdName": "Id",
     "data": (payload map ((item, index) -> 
            
             if(status_flag == "P")
             {
				 ("External_ID__c": item.installmentId as String) if(eventType == "Create"), 
				 "Id": item.id,
				 "CEM_GSMIntegrationStatus__c": "Successful"
             }
             else
             {
				 "Id": item.id,
				 "CEM_GSMIntegrationStatus__c": "Error",
				 "CEM_GSMIntegrationMessage__c":item.errorMessage    
             }))
}
