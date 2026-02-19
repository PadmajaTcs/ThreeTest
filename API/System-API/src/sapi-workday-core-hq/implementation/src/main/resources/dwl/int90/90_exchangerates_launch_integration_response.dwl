/*
* 20250530 - Marius Paraschiv + Add the tenant mapping to response
*/
output application/json
---
{
 	"transactionName": (vars.file.transactionName default ""),
    "tenant": (vars.file.path splitBy "/")[1],
	"status": "started",
	"WDID": (payload.Envelope.Body.Launch_Integration_Event_Response.Integration_Event.Integration_Event_Reference.*ID filter ($.@"type" == "WID") map $
 default ""),
	"payload": payload
}


