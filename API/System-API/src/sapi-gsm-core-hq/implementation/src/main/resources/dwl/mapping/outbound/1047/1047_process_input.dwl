%dw 2.0
/*
 * 20250604 - jagath vasarla - initial draft for 1047
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_LAST_RUN_DATE: vars.lastRunDate
}