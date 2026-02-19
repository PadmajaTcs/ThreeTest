%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "423",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/workday2sap/integrations/officelocations/sync-officelocations.xml",
	MessageUniqueId: "9451cc46-9788-4674-9ebb-3af1ba956877"
}