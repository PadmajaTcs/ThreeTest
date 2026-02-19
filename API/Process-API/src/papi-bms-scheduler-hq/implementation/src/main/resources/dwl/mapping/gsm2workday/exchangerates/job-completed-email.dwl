%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250430 - Marius Paraschiv + Update the file name values for job completed email
* 20250521 - Marius Paraschiv + Update the sftp property for wdexchangerates
* 20250530 - Marius Paraschiv + Add the connection mapping to response
* 20250925 - Marius Paraschiv + Add the integration action parameter
*/
output application/json
var connection = "https://wd3-impl.workday.com/instance/d/search.htmld?q=wid%3Aidentifier&state=searchCategory-Workday"
    replace 'instance' with (vars.instance default '') 
    replace 'identifier' with (vars.lastWdid default '')
---
if(vars.jobStatus == "Complete")
{
	notificationcategory: "Informative",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: vars.instance default '',
	Messageinfo: "Job completed",
	MessageDetails: "Workday job has been completed successfully.",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Job Id: " ++ (vars.lastWdid default "") ++ "<br>
sFTP: " ++ ( Mule::p("wdexchangerates.sftp.username") default "") ++ "@" ++ ( Mule::p("wdexchangerates.sftp.hostname") default "") ++ "<br>
Link: " ++ connection ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/job-completed-email.dwl",
	MessageUniqueId: "3a2f3767-d764-4c50-9146-a0148f9b0e851"
} else if(vars.jobStatus == "Aborted"){
	notificationcategory: "Error",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: vars.instance default '',
	Messageinfo: "Job aborted",
	MessageDetails: if(vars.errorMessage != "") (vars.errorMessage map ($.Severity_Level_Reference ++ ": " ++ $.Message_Summary) joinBy("<br>")) else "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Job Id: " ++ (vars.lastWdid default "") ++ "<br>
sFTP: " ++ ( Mule::p("wdexchangerates.sftp.username") default "") ++ "@" ++ ( Mule::p("wdexchangerates.sftp.hostname") default "") ++ "<br>
Link: " ++ connection ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/job-completed-email.dwl",
	MessageUniqueId: "78f9c277-e332-49a1-ae99-1808bc4c8567"
} else {
	notificationcategory: "Error",
	IntegrationID: "90",
	IntegrationAction: "gsm to workday",
	WorkdayTenant: vars.instance default '',
	Messageinfo: "Job completed with errors",
	MessageDetails: if(vars.errorMessage != "") (vars.errorMessage map ($.Severity_Level_Reference ++ ": " ++ $.Message_Summary) joinBy("<br>")) else "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Job Id: " ++ (vars.lastWdid default "") ++ "<br>
sFTP: " ++ ( Mule::p("wdexchangerates.sftp.username") default "") ++ "@" ++ ( Mule::p("wdexchangerates.sftp.hostname") default "") ++ "<br>
Link: " ++ connection ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/resources/dwl/mapping/gsm2workday/exchangerates/job-completed-email.dwl",
	MessageUniqueId: "8ee07ac7-34e7-424f-9a42-604cf632e751"
}
