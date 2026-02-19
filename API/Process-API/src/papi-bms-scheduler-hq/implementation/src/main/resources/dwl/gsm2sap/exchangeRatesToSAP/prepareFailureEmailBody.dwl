%dw 2.0
/*
* INT 90 - Mapping Sync exchange rates
* 20250324 - Marius Paraschiv + Update some fields of mapping
* 20250326 - Marius Paraschiv + Update the value of message info with details
* 20250925 - Marius Paraschiv + Add the integration action parameter
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID: "90",
	IntegrationAction: "gsm to sap",
	GsmTenant: Mule::p('dbOracle.sid'),
	Messageinfo: "Error from scheduler gsm to sap about exchange rates",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/gsm2sap/integrations/exchangerates/sync-unexchangeRatesToSap.xml",
	MessageUniqueId: "022c30f1-c0b1-4c15-ab97-7db0dd3b38ff"
}