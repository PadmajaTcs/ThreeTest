%dw 2.0
output application/json
/*
* 2025-08-28 - shubham singh - initial draft for failure details
* 2025-09-09 - shubham singh - errorType updated
*/
var v1 = (flatten(payload.payload)) map $ groupBy ($.gsmStatus ++ $.bpUpdateStatus) 
---
{
    "bpFailure" : v1."10" map {
		"GSM Status" : "Pass",
		"Workday BP Status" : "Fail",
		"batchId" :$.batchId,
		"comment" : $.comment
	},
    "success" : v1."01" map {
		"GSM Status" : "Fail",
		"Workday BP Status" : "Pass",
		"batchId" :$.batchId,
		"comment" : $.comment
	},
    "failure" : v1."00" map {
		"GSM Status" : "Fail",
		"Workday BP Status" : "Fail",
		"batchId" :$.batchId,
		"comment" : $.comment
	}
}