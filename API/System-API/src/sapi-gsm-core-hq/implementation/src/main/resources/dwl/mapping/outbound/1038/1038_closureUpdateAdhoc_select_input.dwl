%dw 2.0
/*
 * 20250708 - Shubham Singh -  initial draft for INT-1038
 */
output application/java
---
{
	batchId: vars.batchId,
	poNumber: vars.propertyValue
}