%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "328",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/costcenterandfunds/costcenterandfunds.xml",
	MessageUniqueId: "50a53f37-f080-4584-a03b-1983feb0e84a"
}