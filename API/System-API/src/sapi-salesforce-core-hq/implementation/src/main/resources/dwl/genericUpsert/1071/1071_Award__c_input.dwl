%dw 2.0
import * from dw::core::Strings
output application/java
/*
 * 20250604 - ramya shenoy - initial file drafted for 1071
 * 20250923 - sakshi chaurasia- field got renamed at CEM end
 * 20251014 - paraschiv marius - update the mapping for external id
 * 20251014 - paraschiv marius - add a condition for mapping id award
 */
---
{
	"objectName": "Award__c",
	"externalIdName": "External_ID__c",
	"data": payload map ((item, index) -> 
    {   
        "External_ID__c": if(!isBlank(item.awardId)) item.awardId as String else item.awardId,
        "CEM_GSM_Award_Number__c": item.awardNumber,
        "Award_Status__c": capitalize(item.awardStatus),
        "CEM_ExchangeRateOverride__c":item.exchangeRate
    })
}