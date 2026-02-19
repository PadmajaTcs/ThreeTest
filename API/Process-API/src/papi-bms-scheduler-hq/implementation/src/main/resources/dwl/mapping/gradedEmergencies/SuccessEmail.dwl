%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for sap emergencies action 
* 20251022 - Aurelia Cadar - Added condition for error records
* 20251022 - Aurelia Cadar - Added default value of 0 for sizeOf function
*/
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "352",
	IntegrationAction: "ems2 to sap",
	Messageinfo: if((sizeOf(vars.acc filter ($.status == "error")) default 0) > 0) "Job was completed, but some of the records failed." else "Job was completed successfully",
	MessageDetails: "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/ems2sap.integrations.syncgradedemergencies/syncGradedEmergencies.xml",
	MessageUniqueId: "9d3bd6d0-15ff-4681-a992-19e9d80a6a51"
}