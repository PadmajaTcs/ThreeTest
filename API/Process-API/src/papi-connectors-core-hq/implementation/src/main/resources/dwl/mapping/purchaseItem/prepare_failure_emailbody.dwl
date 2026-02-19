%dw 2.0
output application/json
/*
 * 20250707 - Jagath Vasarla - inital file drafted for INT-1086
 * 20250729 - snehith pabba - changed messageUniqueId value
 * 20250807 - snehith pabba - changes to messageDetails value
 */
---
{
	notificationCategory: "Error",
	integrationId: "1086",
	integrationAction: "Sync Purchase Item from Workday to GSM",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	fileName: "/papi-connectors-core-hq/src/main/mule/purchaseItem/purchaseItem.xml",
	messageUniqueId: "2e6fe317-fc93-4812-a0a9-d66b7648ca20",
	"filePath" : (if(vars.fileName != null)
				 (p("workday.purchaseItem.sftp.processedFilePath") ++ "/" ++ ((vars.fileName splitBy("."))[0] ++ ".error"))
				  else
                 "Error occurred before file processing started")
}