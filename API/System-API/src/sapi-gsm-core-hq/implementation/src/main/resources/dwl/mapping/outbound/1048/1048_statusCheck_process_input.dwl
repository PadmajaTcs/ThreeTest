%dw 2.0
/*
 * 20250612 - satyam pisal -  input params for stored proc
 * 20250723 - abhishek sonavane - updated staging table name property mapping
 */
output application/java
---
{
	P_BATCH_ID: vars.batchId,
	P_STAGING_TBL_NAME: Mule::p('1048.outbound.statusCheck.tableName')
}