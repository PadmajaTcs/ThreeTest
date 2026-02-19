%dw 2.0
/*
 * 20250718 - snehith pabba - initial draft for 1043
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_LAST_RUN_DATE: vars.lastRunDate
}