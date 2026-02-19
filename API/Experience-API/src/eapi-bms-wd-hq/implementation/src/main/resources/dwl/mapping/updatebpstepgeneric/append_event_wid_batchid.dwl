%dw 2.0
/*
 * 20240708 - abhishek sonavane - original version - payload for workday sapi call
 */
output application/json
---
[{
  "eventWid": vars.eventWid,
  "gsmStatus": if (payload.fundCheckStatus== "PASS") ("1") else ("0"),
  "comment": if (payload.fundCheckStatus== "PASS") ("") else (payload.errorReason),
  "batchId": vars.batchId,
  "integrationId": vars.intId
}]