%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250430 - Marius Paraschiv + Update the message details and the value of file name
* 20250521 - Marius Paraschiv + Update the sftp property for wdexchangerates
* 20250530 - Marius Paraschiv + Add the connection mapping to response
* 20250925 - Marius Paraschiv + Add the integration action parameter
*/
output application/json
var connection = "https://wd3-impl.workday.com/instance/d/search.htmld?q=wid%3Aidentifier&state=searchCategory-Workday"
    replace 'instance' with (vars.instance default '') 
    replace 'identifier' with (vars.wdJobId default '')
---
{
	notificationcategory: "Informative",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: vars.instance default '',
	Messageinfo: "Process completed",
	MessageDetails: "The file from the gsm has been successfully uploaded into the sFTP and it is has been picked up by Workday",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
File Name: " ++ (vars.fileName default "") ++ "<br>
Workday Job ID: " ++ (vars.wdJobId default "") ++ "<br>
sFTP: " ++ ( Mule::p("wdexchangerates.sftp.username") default "") ++ "@" ++ ( Mule::p("wdexchangerates.sftp.hostname") default "") ++ "<br>
Link: " ++ connection ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/file-posting-success-email.dwl",
	MessageUniqueId: "2e78d831-77cf-448a-8fdc-0f5497533cce"
}
