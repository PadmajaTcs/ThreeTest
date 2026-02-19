%dw 2.0
/*
 * 20250616 - snehith pabba - original version - prepares input params for stored proc
 */
output application/java
---
{
	"P_BATCH_ID": vars.batchId
}