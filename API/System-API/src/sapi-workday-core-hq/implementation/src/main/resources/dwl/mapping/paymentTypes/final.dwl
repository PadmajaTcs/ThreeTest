%dw 2.0
output application/json
var data =Mule::p('workday.paymentTypes.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
	"records": sizeOf(payload.ID),
	"tenant": (result default[])[0],
	"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
	"data": payload
}