%dw 2.0
output application/json
/*
 * 20250603 - sai vanukuru - inital file drafted for INT-293AA+
 * 20251008 - sai vanukuru - additional details added for messageDetails
 */
---
{
	notificationCategory: "Error",
	integrationId: "293aa",
	integrationAction: "n/a",
	messageInfo: "Job has been failed with errors",
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "")) else ""),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	fileName: "/papi-bms-core-hq/src/main/mule/paymentMethods/paymentMethods.xml",
	messageUniqueId: "52f210db-5f80-4ad7-a7c2-00ec36023bbf"
}