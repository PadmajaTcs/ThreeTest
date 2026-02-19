%dw 2.0
output application/json
/*
 * 20250605 - ramya shenoy - initial file drafted for 1078
 */
---
{
"count" : sizeOf(vars.awardIdFromGsm),
"countSuccess" : sizeOf(vars.passedRecords),
"countFailure" : sizeOf(vars.failedRecords),
"items": vars.passedRecords ++ vars.failedRecords
}