%dw 2.0
output application/json
var data =Mule::p('syncPaymentTypes.sap.postRecord.path') 
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
	"records": sizeOf(payload.status),
	"tenant": (result default[])[0],
	"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
	"data": payload
	
}