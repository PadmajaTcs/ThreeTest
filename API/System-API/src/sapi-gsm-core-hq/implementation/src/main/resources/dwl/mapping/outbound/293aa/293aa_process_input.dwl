%dw 2.0
output application/java
---
{
	"P_BATCH_ID": vars.batchId,
	"P_LAST_RUN_DATE": vars.lastRunDate
}