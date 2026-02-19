%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 * 20250728 - ramya shenoy - updated message unique id
 * 20250829 - sakshi chaurasia - aligned keys with generic template
 */
---
{
	notificationCategory: "ERROR",
	integrationId: vars.eventQueryParams.intId,
	integrationAction: p('intName.' ++ vars.eventQueryParams.intId ),
	messageInfo: ("Issue occured while calling WD EIB integrations") ,
	messageDetails: (error.description default ""),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	fileName: "/papi-bms-core-hq/implementation/src/main/mule/genericEibTrigger/genericEibTrigger.xml",
	messageUniqueId: "bb04d1f7-e0a7-4eb8-b15f-9d922e451964"
}