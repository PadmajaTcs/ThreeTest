%dw 2.0
output application/json
/*
 * 20250627 - soumallya dutta - input params for insert workday 
 * 20250703 - soumallya dutta - Added batchId parameter
 * 07072025 - ankush goel - added integration id and batchid
 */
---
[{
	"integrationId" : p('integrationId.1030'),
	"batchId" : vars.batchId,
    "eventWId": vars.eventWID,
    "gsmStatus": "0",
    "comment": if(isEmpty(payload.P_ERROR_MESSAGE)) "Error in inserting data in GSM" else payload.P_ERROR_MESSAGE
}]

