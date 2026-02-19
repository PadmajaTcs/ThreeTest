%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for sap emergencies action 
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "352",
	IntegrationAction: "ems2 to sap",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/ems2sap.integrations.syncgradedemergencies/syncGradedEmergencies.xml",
	MessageUniqueId: "5734a815-138e-4e5b-8681-537cfe768a2b"
}
