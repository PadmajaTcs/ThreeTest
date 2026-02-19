'
%dw 2.0
/*
 * 20250604 - jagath vasarla - initial draft for 1047
 * 20250626 - jagath vasarla -  corrected file name
 * 20250828 - Jagath Vasarla - Updated transactionDetails
 * 20251008 - sai vanukuru - additional details added for messageDetails
 */
output application/json
---
{
	"notificationCategory": "Error",
	"integrationId": "1047",
	"integrationAction": "Sync Staff Dependent Traveler Profiles from GSM to Concur",
	"messageInfo": "Job has been failed with errors",
	"messageDetails": ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "") ++ " - "  ++ (error.errorMessage.payload.previousErrors.errordescription default "")) else ""),
	"transactionDetails": "<strong><u>Transaction details</u>: </strong><br><br>Batch Id: " 
	++ (vars.eventQueryParams.batchId default "") ++ vars.emailList,
	"fileName": "/papi-bms-scheduler-hq/src/main/mule/staffDependantTravelerProfiles/staffDependantTravelerProfiles.xml",
	"messageUniqueId": "4aa54824-6ec4-42e4-8a23-121f71ebcd23"
}'