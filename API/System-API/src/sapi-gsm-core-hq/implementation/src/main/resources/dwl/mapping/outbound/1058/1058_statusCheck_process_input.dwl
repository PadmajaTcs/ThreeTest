%dw 2.0
/*
 * 20250712 - abhishek sonavane -  input params for stored proc
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_STAGING_TBL_NAME: Mule::p('1058.outbound.statusCheck.tableName')
}