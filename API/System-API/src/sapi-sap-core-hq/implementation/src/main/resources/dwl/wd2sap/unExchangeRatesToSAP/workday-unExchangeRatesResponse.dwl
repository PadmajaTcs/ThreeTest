%dw 2.0
output application/json
var defaultdate = now()
---
["processed records": {
"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
"Total": sizeOf(payload),
"Success": sizeOf(payload filter $.statusMessage == "success"),
"Failed": sizeOf(payload filter $.statusMessage != "success"),
"payload": payload,
},
"Failed to Process records":{
	"Failed records": vars.failedRecords
}
]