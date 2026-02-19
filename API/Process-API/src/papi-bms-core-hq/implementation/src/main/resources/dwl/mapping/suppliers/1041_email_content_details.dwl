%dw 2.0
output application/json
/*
 * 20250722 - Jagath Vasarla - inital file drafted for INT-1041
 * 20250818 - Jagath Vasarla - updated messageDetails attribute
 * 20250822 - Jagath Vasarla - Email Subject Update
 */
---
{
	notificationCategory: if(!isEmpty(vars.workdayResponse) and !(vars.workdayResponse.status contains "F")) "Warning" else "Error",
	integrationId: "1041",
	integrationAction: "Supplier Integration from GSM to Workday",
	messageInfo: if(isEmpty(vars.workdayResponse) or (vars.workdayResponse.status contains "F")) "Job has been failed with errors" else "Job has been completed with warnings",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.eventQueryParams.batchId default ""),
	fileName: "/papi-bms-core-hq/src/main/mule/suppliers/suppliers.xml",
	messageUniqueId: "69694e0d-ccdb-487c-9123-a3d8d59aa9aa"
}