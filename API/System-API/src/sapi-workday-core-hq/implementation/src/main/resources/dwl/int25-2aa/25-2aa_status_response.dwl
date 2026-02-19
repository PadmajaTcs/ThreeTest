%dw 2.0
/*
* 20250724 - ramya shenoy - initial implementation for INT-25-2-AA+
*/
output application/json
---
{
	"transactionName": (vars.file.transactionName default ""),
	"tenant": (vars.file.path splitBy "/")[1],
	"status": payload.Envelope.Body.Get_Integration_Events_Response.Response_Data.Integration_Event.Integration_Event_Data.Integration_Response_Message,
	"status2": payload.Envelope.Body.Get_Integration_Events_Response.Response_Data.Integration_Event.Background_Process_Instance_Data.Background_Process_Instance_Status_Reference.*ID[1],
	"Details": payload.Envelope.Body.Get_Integration_Events_Response.Response_Data.Integration_Event.Background_Process_Instance_Data.*Background_Process_Message_Data map 
{
		"Timestamp": $.Timestamp,
		"Message_Summary": $.Message_Summary,
		"Severity_Level_Reference": $.Severity_Level_Reference[1]
	},
	"payload": payload
}
