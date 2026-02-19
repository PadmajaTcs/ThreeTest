'%dw 2.0
/*
 * 20250617 - jagath vasarla -  initial draft for INT-1051
 * 20250828 - Jagath Vasarla - Updated transactionDetails
 * 20251008 - sai vanukuru - additional details added for messageDetails
 */
output application/json
---
{
	"notificationCategory": "Error",
	"integrationId": "1051",
	"integrationAction": "Sync Non Staff Traveler Profiles from CVENT to Concur",
	"messageInfo": "Job has been failed with errors",
	"transactionDetails": "<strong><u>Transaction details</u>: </strong><br><br>Batch Id: " 
	++ (vars.eventQueryParams.batchId default "") ++ vars.emailList,
	"messageDetails": ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "") ++ " - "  ++ (error.errorMessage.payload.previousErrors.errordescription default "")) else ""),
	"messageUniqueId": "05768dae-1b26-48da-971d-0db150e19195",
	"fileName": "/papi-bms-scheduler-hq/src/main/mule/nonStaffWorkforceTravelerProfiles/nonStaffWorkforceTravelerProfiles.xml",
}'