%dw 2.0
/*
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250828 - shubham singh - Updated message details
 * 20250829 - shubham singh - Attributes and variable name changes
 * 20250902 - shubham singh - Integration id updated
 * 20250903 - shubham singh - Integration id updated
 */
output application/json
---
{
	notificationCategory: "Error",
	integrationId: (vars.eventQueryParams.intId default "1032"),
	integrationAction: "Update Workday Business Process step",
	messageInfo: "Error",
	messageDetails: vars.errorDescription default ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.eventQueryParams.batchId default ""),
	fileName: "/papi-bms-core-hq/src/main/mule/updateWdBpStepGeneric/updateWdBpStepGeneric.xml",
	messageUniqueId: "9d8ad7e2-7f6e-4580-bc06-06fb05594f00"
}