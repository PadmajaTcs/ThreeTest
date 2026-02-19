%dw 2.0
import * from dw::core::Strings
output application/java
/*
* 20250605 - ramya shenoy - initial file drafted for 1078
* 20250923 - sakshi chaurasia- field got renamed at CEM end
* 20251016 - Marius Paraschiv - apply new change regarding the external id
* 20251016 - Marius Paraschiv - add extra condition for mapping regarding award id
*/
---
{
	"objectName": "Award__c",
	"externalIdName": "External_ID__c",
	"data": payload map ((item, index) ->
    {   
        "External_ID__c": if(!isBlank(item.awardId)) item.awardId as String else item.awardId,
        "CEM_GSM_Award_Number__c": item.awardNumber,
        "CEM_StartDate__c": (item.startDateActive as DateTime as String {format :'YYYY-MM-dd'}) as Date default null,
        "CEM_EndDate__c":(item.endDateActive as DateTime as String {format :'YYYY-MM-dd'}) as Date default null,
        "CEM_AwardClosedDate__c":(item.closeDate as DateTime as String {format :'YYYY-MM-dd'}) as Date default null,
        "Award_Status__c":capitalize(item.awardStatus)
    })
}