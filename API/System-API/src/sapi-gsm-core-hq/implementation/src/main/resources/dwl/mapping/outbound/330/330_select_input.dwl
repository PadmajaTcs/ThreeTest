%dw 2.0
output application/java
---
{
	batchId: vars.batchId,
	lastUpdateDate: vars.lastRunDate
}