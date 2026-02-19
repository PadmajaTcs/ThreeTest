/*
* INT 90 - Mapping Sync exchange rates
* 20250324 - Marius Paraschiv + Update some fields of mapping about gsm
* 20250925 - Marius Paraschiv + Add the integration action parameter
*/
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "90",
	IntegrationAction: "gsm to sap",
	Messageinfo: "Job was completed successfully gsm to sap about exchange rates",
	MessageDetails: "",
	GsmTenant: Mule::p('dbOracle.sid'),
	TransactionDetails:
"<strong><u>Transaction details status</u>: </strong><br>
Total: " ++ (vars.sapResponse..Total[0] default "") ++ "<br>
Success: " ++ (vars.sapResponse..Success[0] default "") ++ "<br>
Failed: " ++ (vars.sapResponse..Failed[0] default "") ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/gsm2sap/integrations/exchangerates/sync-unexchangeRatesToSap.xml",
	MessageUniqueId: "41940318-c334-4d06-9f2f-f3dafd67616b"
}