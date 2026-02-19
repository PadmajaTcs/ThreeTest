%dw 2.0
/*
 * 20250604 - jagath vasarla -  initial draft for INT-1046
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_LAST_RUN_DATE: vars.lastRunDate
}