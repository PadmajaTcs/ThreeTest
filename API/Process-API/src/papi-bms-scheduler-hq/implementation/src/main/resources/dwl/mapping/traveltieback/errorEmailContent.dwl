%dw 2.0
output application/json
---
{
	notificationcategory: "Error",
	IntegrationID:  "498",
	IntegrationAction: "n/a",
	Messageinfo: "Error from scheduler",
	MessageDetails: (error.description ++ "<br>" ++ (error.errorMessage.payload..message[0] default "")) default "",
	TransactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
Flow: " ++ (vars.params.flow default "Status") ++ "<br>
<br>
",
	filename: "/papi-bms-scheduler-hq/implementation/src/main/mule/traveltieback/traveltieback.xml",
	MessageUniqueId: "e61be58a-c162-4896-9208-46a3bc56cdb1"
}