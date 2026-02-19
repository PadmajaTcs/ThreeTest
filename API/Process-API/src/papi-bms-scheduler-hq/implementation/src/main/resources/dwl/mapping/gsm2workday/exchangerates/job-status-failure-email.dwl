%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250430 - Marius Paraschiv + Update the file name value for job status failure mail
* 20250430 - Marius Paraschiv + Add the mapping field for tenant
* 20250925 - Marius Paraschiv + Add the integration action parameter
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: vars.instance default 'n/a',
	Messageinfo: "Error",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/job-status-failure-email.dwl",
	MessageUniqueId: "b325a2fc-36a9-4d07-b90a-6180de2930be"
}
