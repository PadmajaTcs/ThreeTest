%dw 2.0
output application/json
/*
 * 20250616 - shubham singh - inital file drafted for INT-1035
 * 20250717 - shubham singh - error content file update
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250729 - shubham singh - MessageDetails update
 * 20250827 - shubham singh - IntegrationID updated
 * 20250828 - shubham singh - Attributes and variable name changes
 */
---
{
	notificationCategory: "Error",
	integrationId: "1037",
	integrationAction: "Sync PO Payments and Invoices from GSM to Workday",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.eventQueryParams.batchId default ""),
	fileName: "/papi-bms-core-hq/src/main/mule/poPaymentsAndInvoices/poPaymentsAndInvoices.xml",
	messageUniqueId: "776a2df4-b3be-4f77-8ebe-d58423cea74f"
}