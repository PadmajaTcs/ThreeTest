%dw 2.0
/*
 * 20240612 - sai vanukuru - original version - prepare input params for stored proc
 */
output application/java
---
{
	"P_BATCH_ID": vars.batchId,
	"P_LAST_RUN_DATE": vars.lastRunDate
}