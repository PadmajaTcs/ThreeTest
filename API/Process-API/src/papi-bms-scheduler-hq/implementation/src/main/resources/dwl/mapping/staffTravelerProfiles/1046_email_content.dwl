'%dw 2.0
/*
 * 20250604 - jagath vasarla -  initial draft for INT-1046
 * 20250626 - jagath vasarla -  corrected file name
 * 20250828 - Jagath Vasarla - Updated transactionDetails
 * 20251008 - sai vanukuru - additional details added for messageDetails
 */
output application/json
---
{
	"notificationCategory": "Error",
	"integrationId": "1046",
	"integrationAction": "Sync Staff Traveler Profiles from GSM to Concur",
	"messageInfo": "Job has been failed with errors",
	"transactionDetails": "<strong><u>Transaction details</u>: </strong><br><br>Batch Id: " 
	++ (vars.eventQueryParams.batchId default "") ++ vars.emailList,
	"messageDetails": ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "") ++ " - "  ++ (error.errorMessage.payload.previousErrors.errordescription default "")) else ""),
	"messageUniqueId": "82e2404e-04d1-460c-84f2-33d878adc6be",
	"errorCode": "Name field truncated",
	"fileName": "/papi-bms-scheduler-hq/src/main/mule/staffTravelerProfiles/staffTravelerProfiles.xml",
}'