%dw 2.0
/*
 * 20250713 - soumallya dutta -  initial draft for INT-1042
 */
output application/java
---
{
	"P_BATCH_ID": vars.batchID,
	"P_VENDOR_NUM" : vars.propertyValue,
	"P_LAST_RUN_DATE": null
}