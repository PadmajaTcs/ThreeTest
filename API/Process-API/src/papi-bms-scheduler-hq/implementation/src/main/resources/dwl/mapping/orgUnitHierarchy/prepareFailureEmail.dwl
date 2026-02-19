%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "330",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/gsm2sap/integrations/orgunitshierarchy/sync-orgunitshierarchy.xml",
	MessageUniqueId: "98abbc3d-4d1c-4146-b82d-29b7c2bbf052"
}