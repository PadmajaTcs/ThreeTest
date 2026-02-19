%dw 2.0
/*
 * 20260115 - ankush goel - original version - payload for workday sapi call
 */
output application/json
---
{
	"fundsCheckStatus": {
		"id": if ( vars.requestPayload.gsmStatus == "0" ) "initialFundsFail" 
else if ( vars.requestPayload.gsmStatus == "1" ) "initialFundsPass"
else if ( vars.requestPayload.gsmStatus == "2" ) "finalFundsFail"
else "finalFundsPass"
	}
}