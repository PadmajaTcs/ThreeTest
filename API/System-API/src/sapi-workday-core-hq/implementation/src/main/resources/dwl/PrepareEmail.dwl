%dw 2.0
output application/json
/*
* Prepare Email Body
* 2023-09-14 + Dario Diaz + Prepare Email Body
*/
---
{
	notificationcategory: "Informative",
	IntegrationID: (vars.integrationname default ""),
	IntegrationAction: (vars.processname default ""),
	Messageinfo: "Process completed",
	MessageDetails: "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
Run id:  <strong>" ++ (vars.saverunid  default "") ++ "</strong><br>
File name:  <strong>" ++ (vars.filename default "") ++ "</strong><br>
<br>
",
	filename: "/sapi-workday-core-hq/src/main/mule/journal/journal-get.xml",
	MessageUniqueId: vars.messageUnique
	
	}