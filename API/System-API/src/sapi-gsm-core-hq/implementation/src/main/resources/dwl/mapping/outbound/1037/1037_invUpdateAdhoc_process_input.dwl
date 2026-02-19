%dw 2.0
/*
 * 20250604 - Shubham Singh -  initial draft for INT-1037
 */
output application/java
---
{
	"P_BATCH_ID": vars.batchID,
	"P_PO_NUMBER" : vars.propertyValue,
	"P_RUN_DATE": null
}