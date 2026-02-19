%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for one emergencies action 
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "335",
	IntegrationAction: "ems2 to one",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/ems2one/integrations/gradedemergencies/sync-gradedemergencies.xml",
	MessageUniqueId: "297889b7-247c-4bbd-af98-60506c3dd263"
}