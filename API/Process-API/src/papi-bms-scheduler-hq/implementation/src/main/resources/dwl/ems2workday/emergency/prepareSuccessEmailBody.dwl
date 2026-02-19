%dw 2.0
/*
* 20251020 - Marius Paraschiv + Adjust the mapping for emergencies transaction details 
*/
import countingDataStruct from dwl::mapping::ems2workday::gradedemergencies::gradedemergencies
output application/json
---
{
	notificationcategory: "Informative",
	IntegrationID: "INT187",
	IntegrationAction: "ems2 to wd",
	WorkdayTenant: (Mule::p('workday.emergency.user') splitBy '@')[1],
	Messageinfo: "Job was completed",
	MessageDetails: if (vars.counting > 0) countingDataStruct(vars.emailAttachment).part
		else "There is no graded emergencies available in ems2 for date" ++ " - " ++ (vars.lastruntime default ''),
	TransactionDetails: countingDataStruct(vars.emailAttachment).data,
	filename: "/papi-bms-scheduler-hq/src/main/mule/ems2workday/integrations/emergency/sync-emergency.xml",
	MessageUniqueId: "f809c8da-5af3-486e-8243-7edb12167aad"
}