%dw 2.0
output application/json
/*
 * 20250616 - snehith pabba - inital file drafted for INT-1035
 * 20250729 - snehith pabba - changed messageUniqueId value
 * 20250807 - snehith pabba - changes to messageDetails value
 */
---
{
	notificationCategory: "Error",
	integrationId: "1035",
	integrationAction: "Sync PO Receipts from Workday to GSM",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.message != null) ("<br>"  ++ (error.errorMessage.payload.message default "")) else ""),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	fileName: "/papi-connectors-core-hq/src/main/mule/poReceipts/poReceipts.xml",
	messageUniqueId: "c7584eb5-1444-455b-8782-d2bfbbd99967",
	"filePath" : (if(vars.fileName != null)
				 (p("workday.poReceipts.sftp.processedFilePath") ++ "/" ++ ((vars.fileName splitBy("."))[0] ++ ".error"))
				  else
                 "Error occurred before file processing started")
}