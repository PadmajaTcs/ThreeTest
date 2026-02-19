%dw 2.0
/*
 * 20250112 - sai vanukuru - original version - payload for workday sapi call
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