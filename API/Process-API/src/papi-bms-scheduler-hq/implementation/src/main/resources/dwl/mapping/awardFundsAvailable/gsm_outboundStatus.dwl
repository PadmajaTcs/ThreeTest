%dw 2.0
output application/json
---
{
"count" : sizeOf(vars.awardIdFromGsm),
"countSuccess" : sizeOf(vars.passedRecords),
"countFailure" : sizeOf(vars.failedRecords),
"items": vars.passedRecords ++ vars.failedRecords
}