%dw 2.0
output application/json
/*
 * 20250708 - shubham singh - inital file drafted for INT-1038
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250729 - shubham singh - MessageDetails update
 * 20250827 - shubham singh - IntegrationID updated
 * 20250828 - shubham singh - Attributes and variable name changes
 */
---
{
	notificationCategory: "Error",
	integrationId: "1038",
	integrationAction: "Sync PO Closure from GSM to Workday",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.eventQueryParams.batchId default ""),
	fileName: "/papi-bms-core-hq/src/main/mule/poClosure/poClosure.xml",
	messageUniqueId: "5cd10f4f-abf4-452f-9a4a-f83df1735ce8"
}