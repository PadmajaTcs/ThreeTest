%dw 2.0
/*
 * 20240119 - jerome carton - additional info to the payload output
 */
output application/json
var data =Mule::p('workday.genericpositions.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
//var dateinpast = now() - 'PT1H'
var defaultdate = now()
---
{
	"records": sizeOf(payload.positionId),
	"tenant": (result default[])[0],
	"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
	"data": payload
}