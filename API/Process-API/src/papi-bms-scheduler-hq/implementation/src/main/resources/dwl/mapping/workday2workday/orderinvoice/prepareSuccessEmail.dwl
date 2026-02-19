%dw 2.0
output application/json
/*
* INT 329 - Create order invoice success mail
* 20240617 - Marius Paraschiv + Mapping for order invoice success mail
*/
---
{
	notificationcategory: "Informative",
	IntegrationID: "329",
	IntegrationAction: "n/a",
	Messageinfo: "Job was completed successfully",
	MessageDetails: "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/workday2workday/orderinvoice.xml",
	MessageUniqueId: "f15e713f-5907-432e-a60f-c1fc4bd536c7"
}