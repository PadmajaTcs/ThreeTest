%dw 2.0
/*
 * 20260115 - ankush goel - original version - payload for workday sapi call
 */
output application/json
---
{
	"gsmPoInt005Status": {
		"id": if ( vars.requestPayload.gsmStatus == "1" ) "pass" else "fail"
	}
}