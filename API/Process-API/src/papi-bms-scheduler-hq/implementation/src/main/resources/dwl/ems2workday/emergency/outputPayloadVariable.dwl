%dw 2.0
output application/json
var data =Mule::p('workday.emergency.addOraganizationPath') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
["processed records": {
"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
"tenant": (result default[])[0],
"Total": sizeOf(payload.Envelope.Body) default 0,
"Success": sizeOf(payload.Envelope.Body.*Put_Related_Worktags_for_Worktag_Response.Taggable_Reference) default 0,
"Failed": sizeOf(payload.Envelope..Body.*Fault filter $.faultcode == "SOAP-ENV:Client.validationError") default 0,
"payload": payload.Envelope.Body,
},
"Failed to Process records":{
	"Failed records": vars.failedRecords
}
]