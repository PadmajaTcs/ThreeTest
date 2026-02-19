%dw 2.0
/*
* 20251006 - Marius Paraschiv + Update the message details for danger pay areas
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "351",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: if(!isEmpty(error.muleMessage.typedValue.detail)) error.muleMessage.typedValue.detail else (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/src/main/mule/icsc2sap/syncDangerPayAreas.xml",
	MessageUniqueId: "fb5844f5-973a-47f7-ad15-7e895d5d0860"
}