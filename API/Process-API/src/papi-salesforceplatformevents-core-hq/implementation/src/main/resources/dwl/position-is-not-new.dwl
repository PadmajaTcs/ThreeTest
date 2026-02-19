%dw 2.0
/*
* 20241010 - Marius Paraschiv + Update the response of message
* 20254010 - Marius Paraschiv + Update the field transaction details
*/
output application/json
---
{
	integrationId: "28",
	fromAddress: Mule::p('email.spm.orgUnitPosition.fromaddress'),
	toAddress: vars.globalconfigvariable.Notifications.SPM.CreatePositionToAddress default "" as String splitBy(';'),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Position received from the platform event is not new. Id of the record is: " ++ (payload.data.payload.SPM_RecordID__c default "") ++ "<br>",
	fileName: "/papi-salesforceplatformevents-core-hq/src/main/mule/salesforce/eventprocessing/subscribe-channel-listeners.xml",
	MessageUniqueId: "84814cb4-db0b-4b92-8b28-e23a8688f83e"
}