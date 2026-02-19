%dw 2.0
/*
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20240730- soumallya dutta-  Updated IntegrationID naming convention
 * 20250814 - purbayan saha - Updated Messageinfo
 * 20250829 - soumallya dutta - Attributes and variable name changes
 */
output application/json
---
{
	notificationCategory: "ERROR",
	integrationId: vars.intId,
	integrationAction: "Goods & Service requisitions",
	messageInfo: (error.description ++ " " ++ (error.errorMessage.payload.message default "")) default "",
	messageDetails: "Failure occurred during the process.",
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br><br>Batch Id: " 
	++ (vars.batchId default ""),
	fileName:  "/papi-bms-core-hq/src/main/mule/requisitions/requisitions.xml",
	messageUniqueId: "d3e61cd5-f1c9-4a8f-9952-3d7843cd2803"
}