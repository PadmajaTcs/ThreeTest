%dw 2.0
output application/json
/*
 * 20250721 - snehith pabba - inital file drafted for INT-1043
 * 20250729 - snehith pabba - Added changes to messageUniqueId value
 * 20250818 - Jagath Vasarla - Updated messageDetails Attribute
 */
---
{
	notificationCategory: "Error",
	integrationId: Mule::p('integrationId.itemPriceUpdate.1043'),
	integrationAction: "Sync item price updates from GSM to ONE",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	fileName: "/papi-connectors-core-hq/src/main/mule/itemPriceUpdate/itemPriceUpdate.xml",
	messageUniqueId: "e952fd1f-2ff6-4622-82d8-4644488b76ce"
}