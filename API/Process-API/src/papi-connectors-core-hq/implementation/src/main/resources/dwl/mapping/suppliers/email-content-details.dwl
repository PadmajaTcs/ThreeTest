%dw 2.0
output application/json
/*
 * 20250717 - soumallya dutta - email conversion for 1042
 * 20250729 - shubham singh - MessageUniqueId changes
 * 20250829 - soumallya dutta - Attributes and variable name changes
 */
---
{
	notificationCategory: "Error",
	integrationId: "1042",
	integrationAction: "Sync status from one to gsm for Suppliers integration",
	messageInfo: "Job has been failed with errors",
	messageDetails: ("issue in file received from one network" ),
	transactionDetails: "<strong><u>Transaction details</u>: </strong><br>" 
	 ++ "<br>Batch Id: " ++ (vars.batchId default ""),
	fileName: "/papi-connectors-core-hq/src/main/mule/suppliers/one2gsmstatusupdate.xml",
	messageUniqueId: "cc68cde6-bc6a-4052-a8d3-cd0224aa694a",
	filePath : payload.filefromONE default ""
	}