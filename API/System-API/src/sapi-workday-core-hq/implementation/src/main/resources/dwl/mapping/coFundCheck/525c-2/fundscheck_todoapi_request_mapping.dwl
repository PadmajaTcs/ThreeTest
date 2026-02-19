%dw 2.0
/*
 * 20260115 - ankush goel - original version - payload for workday sapi call
 * 20260121 - ankush goel - updated logic for status
 */
output application/json
---
{
	"stepAction": {
		"id": p('workday.toDoApi.stepActionId')
	},
	"comment": (if ( vars.requestPayload.gsmStatus == "0" ) ("Funds check failed " ++ vars.requestPayload.comment)
else if ( vars.requestPayload.gsmStatus == "1" ) "Funds check Passed"
else if ( vars.requestPayload.gsmStatus == "2" ) ("Funds check failed " ++ vars.requestPayload.comment)
else "Funds check Passed")
}