%dw 2.0
/*
 * 20251023 - Paraschiv Marius - Update message details with total and success nr records
 */
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "341",
	IntegrationAction: "n/a",
	Messageinfo: "Job was completed successfully",
	MessageDetails: if(payload != null) "Number of processed records: " ++ sizeOf(payload) ++ " " ++ "Successful Records: " ++ sizeOf(payload filter ($.status == 'success')) else 0,
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/undss2sap/countriescities.xml",
	MessageUniqueId: "53abbc3d-4d1c-4146-b82d-29b7c2bbf052"
}