%dw 2.0
/*
 * 20260115 - ankush goel - original version - payload for workday sapi call
 */
output application/json
---
{
	"stepAction": {
		"id": p('workday.toDoApi.stepActionId')
	},
	"comment": if ( vars.requestPayload.gsmStatus == "1" ) "Passed" else ("Failed " ++ vars.requestPayload.comment)
}