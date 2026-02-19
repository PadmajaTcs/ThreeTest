%dw 2.0
output application/json
/*
* Transform the Aggregated Response
* 2024-02-02 + Srinu Kayakokula + Mapping the payload to Final Output
*/
var data =Mule::p('workday.bankBranches.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
"records": sizeOf(payload) default 0,
"tenant": (result default[])[0],
"duration": ( defaultdate -  (vars.calculateduration_startTime default defaultdate)),
"data": payload
}
