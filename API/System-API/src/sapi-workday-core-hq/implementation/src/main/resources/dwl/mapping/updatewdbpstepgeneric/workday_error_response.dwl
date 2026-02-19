%dw 2.0
/*
 * #20250617 - Sunip Bhattacharyya - error response payload mapping
 * #20250807 - abhishek sonavane - updated comment field to capture error message from until successful
 */
output application/json
var response = {
	"integrationId" : vars.requestPayload.integrationId,
	"batchId" : vars.requestPayload.batchId,
    "eventWid" : vars.requestPayload.eventWid,
    "gsmStatus" : vars.requestPayload.gsmStatus default null,
    "bpUpdateStatus" : "0",
    "comment" : vars.bpStepErrorResponse
}
---
vars.workdayResponse + response