%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for wd emergencies action
*/
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID: "INT187",
	IntegrationAction: "ems2 to wd",
	WorkdayTenant: (Mule::p('workday.emergency.user') splitBy '@')[1],
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename: "/papi-bms-scheduler-hq/src/main/mule/ems2workday/ems2workdayScheduler.xml",
	MessageUniqueId: "5529b504-e224-49e3-a630-2dee202cd2a1"
}