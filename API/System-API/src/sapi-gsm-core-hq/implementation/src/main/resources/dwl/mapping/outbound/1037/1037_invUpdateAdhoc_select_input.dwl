%dw 2.0
/*
 * 20250604 - Shubham Singh -  initial draft for INT-1037
 */
output application/java
---
{
	batchId: vars.batchId,
	poNumber: vars.propertyValue
}