%dw 2.0
output application/json
var status = vars.spmRecordTypeQueryResponse groupBy $.id
var failedRecords = (vars.cemUpsertResponse.items groupBy $.payload.success)["false"]
---
failedRecords map {
  "uniqueId": status[$.payload.id].externalIdC reduce $,
  "status":  "F",
  "reason": $.payload.errors joinBy('|| ')
} default []