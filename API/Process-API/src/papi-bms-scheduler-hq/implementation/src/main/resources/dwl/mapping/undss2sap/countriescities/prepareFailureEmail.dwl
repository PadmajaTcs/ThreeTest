%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "341",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/undss2sap/countriescities.xml",
	MessageUniqueId: "53abbc3d-4d1c-4146-b82d-29b7c2bbf052"
}