%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "293",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/syncPaymentTypes/syncPaymentTypes.xml",
	MessageUniqueId: "c86bb369-fdb9-4e65-aed4-50889b1c2ed4"
}