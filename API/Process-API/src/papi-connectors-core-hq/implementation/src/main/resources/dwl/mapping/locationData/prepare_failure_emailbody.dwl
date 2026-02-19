%dw 2.0
output application/json
/*
 * 20250707 - snehith pabba - inital file drafted for INT-1088
 * 20250729 - snehith pabba - changed messageUniqueId value
 * 20250807 - snehith pabba - changes to messageDetails value
 */
---
{
	notificationCategory: "Error",
	integrationId: "1088",
	integrationAction: "Sync Location Data from Workday to GSM",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	fileName: "/papi-connectors-core-hq/src/main/mule/locationData/locationData.xml",
	messageUniqueId: "c9a52188-ddaa-44e4-8376-e7c0c0d7aca5",
	filePath : (if(vars.fileName != null)
						vars.fileName  
				  		else
                 		"Error occurred before file processing started")
}