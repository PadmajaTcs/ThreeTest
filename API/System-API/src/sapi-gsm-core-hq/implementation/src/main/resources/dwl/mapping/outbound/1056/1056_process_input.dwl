%dw 2.0
/*
 * 20240624 - abhishek sonavane - original version - prepares input params for stored proc
 */
output application/java
---
{
	"P_BATCH_ID": vars.batchId,
	"P_LAST_RUN_DATE": vars.lastRunDate
}