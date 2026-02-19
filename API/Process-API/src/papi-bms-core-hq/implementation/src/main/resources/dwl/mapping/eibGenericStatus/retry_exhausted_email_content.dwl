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
	messageInfo: "Retry exhausted for counter for batch Id:" ++ vars.objStoreResponse.objectproperties.batchId,
	messageDetails: (error.description default ""),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	fileName: "/papi-bms-core-hq/src/main/mule/genericEibStatus/genericEibStatus.xml",
	messageUniqueId: "bf55b7ed-2d18-4983-b5ec-ac3d3ce6b6dc"
}