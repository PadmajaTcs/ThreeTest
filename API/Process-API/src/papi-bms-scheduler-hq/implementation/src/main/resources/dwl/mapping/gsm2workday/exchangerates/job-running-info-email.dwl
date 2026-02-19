%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250430 - Marius Paraschiv + Update the file name values for job running email
* 20250521 - Marius Paraschiv + Update the sftp property for wdexchangerates
* 20250430 - Marius Paraschiv + Add the mapping field for tenant
*/
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: 'n/a',
	Messageinfo: "Job running",
	MessageDetails: "A Workday job is already running",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
File Name: " ++ (vars.fileName default "") ++ "<br>
sFTP: " ++ ( Mule::p("wdexchangerates.sftp.username") default "") ++ "@" ++ ( Mule::p("wdexchangerates.sftp.hostname") default "") ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/job-running-info-email.dwl",
	MessageUniqueId: "f4deacc5-72e4-408a-8a7c-09c08862bfe5"
}
