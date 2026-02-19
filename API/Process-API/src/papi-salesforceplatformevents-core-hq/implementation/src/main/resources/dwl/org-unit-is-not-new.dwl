%dw 2.0
/*
* 20241010 - Marius Paraschiv + Update the response of message
*/
output application/json
---
{
	integrationId: "28",
	fromAddress: Mule::p('email.spm.orgUnitPosition.fromaddress'),
	toAddress: vars.globalconfigvariable.Notifications.SPM.OrgUnitToAddress default "" as String splitBy(';'),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Org unit received from the platform event is not new. Id of the record is: " ++ (payload.data.payload.SPM_RecordID__c default "") ++ "<br>",
	fileName: "/papi-salesforceplatformevents-core-hq/src/main/mule/salesforce/eventprocessing/subscribe-channel-listeners.xml",
	MessageUniqueId: "807e3e88-e39e-4b7d-a6f2-48def4635118"
}