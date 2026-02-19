%dw 2.0
/*
 * 20250112 - sai vanukuru - original version - payload for workday sapi call
 */
output application/json
---
[{
  "eventWid": vars.eventWid,
  "gsmStatus": (if ((["initialFundsCheck", "initialFundsFail"] contains vars.lastStatus) and payload.fundCheckStatus == "PASS")
  "1"
else if ((["initialFundsCheck", "initialFundsFail"] contains vars.lastStatus) and payload.fundCheckStatus != "PASS")
  "0"
else if ((["initialFundsPass", "finalFundsFail"] contains vars.lastStatus) and payload.fundCheckStatus != "PASS")
  "2"
else
  "3"),
  "comment": if (payload.fundCheckStatus== "PASS") ("") else (payload.errorReason),
  "batchId": vars.batchId,
  "poNumber": vars.poNumber,
  "integrationId": vars.intId
}]