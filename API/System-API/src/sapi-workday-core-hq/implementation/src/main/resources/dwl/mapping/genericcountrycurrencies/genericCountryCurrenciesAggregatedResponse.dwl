%dw 2.0
output application/json
/*
* Transform the Aggregated Response
* 2024-02-14 - Bianca N - Map the payload to final output
*/
var data = Mule::p('workday.countryCurrencies.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
"records": sizeOf(payload.Report_Data) default 0,
"tenant": (result default[])[0],
"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
"data": payload
}