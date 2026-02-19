%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for one emergencies action 
*/
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "335",
	IntegrationAction: "ems2 to one",
	Messageinfo: "Job was completed successfully",
	MessageDetails: "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/ems2one/integrations/gradedemergencies/sync-gradedemergencies.xml",
	MessageUniqueId: "f01dfa02-5645-4419-9ff1-c6f3ce4c5060"
}