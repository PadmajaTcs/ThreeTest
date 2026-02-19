%dw 2.0
/*
* 20250827 - Marius Paraschiv + Update the mapping regarding the integration id
*/
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "346",
	IntegrationAction: "n/a",
	Messageinfo: "Job was completed successfully",
	MessageDetails: "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
status: " ++ (vars.sapResponse.approvalStatus.name default "") ++ "<br>
Comment: " ++ (vars.comment default "") ++ "<br>
<br>
",
	filename: "/papi-bms-core-hq/src/main/mule/purchaseorders/purchaseorders.xml",
	MessageUniqueId: "ee51ebb9-f874-4fd7-9fbc-77de37da251c"
}