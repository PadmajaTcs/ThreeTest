%dw 2.0
/*
* 20250827 - Marius Paraschiv + Update the mapping regarding the integration id
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID: "346",
	IntegrationAction: "n/a",
	Messageinfo: "Job has been failed with errors",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-core-hq/src/main/mule/purchaseorders/purchaseorders.xml",
	MessageUniqueId: "4a61a02d-0f1a-4d6f-8331-7434b2f04736"
}