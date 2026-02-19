%dw 2.0
output application/json
/*
 * 20250717 - soumallya dutta - inital file drafted for INT-1042
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250829 - soumallya dutta - Attributes and variable name changes
 */
---
{
	notificationCategory: "Error",
	integrationId: "1042",
	integrationAction: "Supplier Integration from GSM to ONE",
	messageInfo: "Job has been failed with errors",
	messageDetails: (error.description default ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.eventQueryParams.batchId default ""),
	fileName: "/papi-bms-core-hq/src/main/mule/suppliers/suppliers.xml",
	messageUniqueId: "e27989c4-adce-48a3-9018-0284583ae900"
}