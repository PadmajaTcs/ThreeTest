%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "472",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/traveldelinquency/traveldelinquency.xml",
	MessageUniqueId: "19e18a02-8cca-4c13-baef-cd85c6dcc698"
}