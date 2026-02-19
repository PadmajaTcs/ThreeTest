%dw 2.0
%dw 2.0
/*
 * #20250617 - Sunip Bhattacharyya - success response payload mapping
 * #20250906 - Shubham Singh - Comment field updated
 */
output application/json
var response = {
	"integrationId" : vars.requestPayload.integrationId,
	"batchId" : vars.requestPayload.batchId,
    "eventWid" : vars.bpStepResponse.Envelope.Body.Approve_Business_Process_Response.Event_Reference.ID,
    "gsmStatus" : vars.requestPayload.gsmStatus default null,
    "bpUpdateStatus" : "1",
    "comment" : error.errorMessage.payload.Envelope.Body.Fault.faultstring default (vars.requestPayload.comment default null)
}
---
vars.workdayResponse + response