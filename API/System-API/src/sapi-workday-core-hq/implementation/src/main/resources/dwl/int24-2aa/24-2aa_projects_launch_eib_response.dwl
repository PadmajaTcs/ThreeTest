/*
* 20250724 - ramya shenoy - initial implementation for INT-24-2-AA+
*/
%dw 2.0
output application/json
---
{
 	"transactionName": (vars.file.transactionName default ""),
    "tenant": (vars.file.path splitBy "/")[1],
	"WDID": (payload.Envelope.Body.Launch_EIB_Response.Integration_Event.Integration_Event_Reference.*ID filter ($.@"type" == "WID") map $
 default ""),
	"payload": payload
}