%dw 2.0
output application/java
---
{
	"Name": payload.POSITION_TITLE as String,
	"SPM_ExternalID__c": payload.FLEX_VALUE_ID as String,
	"SPM_Active__c": payload.IS_ACTIVE == 'Y'
}