%dw 2.0
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "330",
	IntegrationAction: "n/a",
	Messageinfo: "Job was completed successfully",
	MessageDetails: payload,
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/orgUnitHierarchy/workday2sapconcur.xml",
	MessageUniqueId: "c14803f5-d106-4ed6-9b73-a51deae3a250"
}