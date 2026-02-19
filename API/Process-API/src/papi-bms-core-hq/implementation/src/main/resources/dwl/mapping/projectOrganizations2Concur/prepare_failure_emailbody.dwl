%dw 2.0
output application/json
/*
 * 20250604 - sai vanukuru - initial draft added for INT-328AA+
 * 20251006 - sai vanukuru - notificationCategory has been variablized
 * 20251008 - sai vanukuru - additional details added for messageDetails
 * 20251008 - sai vanukuru - streamlined messageInfo
 */
var category = if(!isEmpty(vars.emailAttachment filter ($.Action == "Update")) or vars.emailAttachment == null) "Error" else "Info"
var messageInfo = if(!isEmpty(vars.emailAttachment filter ($.Action == "Update")) or vars.emailAttachment == null) "Job has been failed with errors" else "Info - please verify the attachment"
---
{
	notificationCategory: category,
	integrationId: "328aa",
	integrationAction: "n/a",
	messageInfo: messageInfo,
	messageDetails: ((error.description default "") ++ if(error.errorMessage.payload.detail != null) (" - "  ++ (error.errorMessage.payload.detail default "")) else ""),
	transactionDetails:
"<strong><u>Transaction details</u>: </strong><br>
<br>
",
	fileName: "/papi-bms-core-hq/src/main/mule/projectOrganizations2Concur/projectOrganizations2Concur.xml",
	messageUniqueId: "e27a2eab-1e9d-42f4-8419-c405cddad76a"
}