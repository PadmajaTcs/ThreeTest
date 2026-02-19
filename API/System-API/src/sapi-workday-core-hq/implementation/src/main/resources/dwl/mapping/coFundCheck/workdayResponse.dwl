%dw 2.0
/*
 * #20251229 - sai vanukuru - success response payload mapping
 */
output application/json
var response = {
	"integrationId" : vars.requestPayload.integrationId,
	"batchId" : vars.requestPayload.batchId,
    "eventWid" : vars.requestPayload.eventWid,
    "gsmStatus" : vars.requestPayload.gsmStatus default null,
    "bpUpdateStatus" : "1",
    "comment" : error.errorMessage.payload default (vars.requestPayload.comment default null)
}
---
vars.workdayResponse + response