%dw 2.0
output application/json
/*
 * 20250604 - purbayansaha-who - initial file drafted for 1079
 */
---
{
	"count" : sizeOf(vars.doaIdFromGsm),
	"countSuccess" : sizeOf(vars.passedRecords),
	"countFailure" : sizeOf(vars.failedRecords),
	"items": vars.passedRecords ++ vars.failedRecords
}
