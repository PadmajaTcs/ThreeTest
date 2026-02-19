'%dw 2.0
/*
 * 20250611 - jagath vasarla -  initial draft for INT-1050
 * 20250828 - Jagath Vasarla - Updated transactionDetails
 * 20251008 - sai vanukuru - additional details added for messageDetails
 */
output application/json
---
{
	"notificationCategory": "Error",
	"integrationId": "1050",
	"integrationAction": "Sync NSMP Traveler Profiles from CVENT to Concur",
	"messageInfo": "Job has been failed with errors",
	"transactionDetails": "<strong><u>Transaction details</u>: </strong><br><br>Batch Id: " 
	++ (vars.eventQueryParams.batchId default "") ++ vars.emailList,
	"messageDetails": ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "") ++ " - "  ++ (error.errorMessage.payload.previousErrors.errordescription default "")) else ""),
	"messageUniqueId": "510d40d9-0bb4-404f-b145-1548bd2d21be",
	"fileName": "/papi-bms-scheduler-hq/src/main/mule/nsmpTravelerProfiles/nsmpTravelerProfiles.xml",
}'