%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 * 20250728 - ramya shenoy - updated message unique id
 */
---
{
	notificationCategory: "ERROR",
	integrationId: vars.eventQueryParams.intId,
	integrationAction: p('intName.' ++ vars.eventQueryParams.intId ),
	messageInfo: "Sync failed. Refer the email link below for more details",
	messageDetails: (vars.emailLink default ""),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	fileName: "/papi-bms-core-hq/src/main/mule/genericEibStatus/genericEibStatus.xml",
	messageUniqueId: "3d2e0c53-fdd1-4fce-b155-e86b1e50b34b"
}