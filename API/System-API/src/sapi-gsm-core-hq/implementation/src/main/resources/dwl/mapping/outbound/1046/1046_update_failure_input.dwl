%dw 2.0
/*
 * 20250604 - jagath vasarla -  initial draft for INT-1046
 */
output application/java
---
payload map (item,index) -> {
	batchId: item.batchId,
	username: item.uniqueId
}