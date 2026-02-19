%dw 2.0
/*
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250814 - purbayan saha - Updated Messageinfo
 * 20250828 - purbayan saha - Updated attribute naming format and variable name
 */
output application/json
---
{
	 notificationCategory: "ERROR",
	 integrationId: "1033",
	 integrationAction: "Synchronization of Purchase Orders between Workday and GSM",
	 messageInfo: (error.description ++ " " ++ (error.errorMessage.payload.message default "")) default "",
	 messageDetails: "Error occurred during the process",
	 transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	 fileName: "/papi-bms-core-hq/src/main/mule/goodsandservicespurchaseorders/purchaseorders.xml",
	 messageUniqueId: "472b57aa-fa61-4fd4-9bfc-d343e2681dd8"
}