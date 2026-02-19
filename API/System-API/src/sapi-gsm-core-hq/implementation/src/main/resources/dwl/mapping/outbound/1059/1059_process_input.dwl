%dw 2.0
/*
 * 20250806 - satyam pisal -  initial draft for INT-1059
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_LAST_RUN_DATE: vars.lastRunDate
}