%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "503",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description default ""),
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	filename:  "/papi-bms-scheduler-hq/implementation/src/main/mule/spm2cvent/integrations/resultframework/resultframework.xml",
	MessageUniqueId: "f68a01ef-ceed-4488-b07b-1f983a22a030"
}