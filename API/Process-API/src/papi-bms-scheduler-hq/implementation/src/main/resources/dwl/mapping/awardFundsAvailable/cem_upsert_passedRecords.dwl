%dw 2.0
output application/json
var status = vars.spmRecordTypeQueryResponse groupBy $.id
var passedRecords = (vars.cemUpsertResponse.items groupBy $.payload.success)["true"]
---
passedRecords map {
  "uniqueId": status[$.payload.id].externalIdC reduce $,
  "status":  "P",
  "reason": ""
} default []