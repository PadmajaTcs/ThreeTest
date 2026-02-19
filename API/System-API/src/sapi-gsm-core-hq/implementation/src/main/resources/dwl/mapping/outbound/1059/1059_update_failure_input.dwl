%dw 2.0
/*
 * 20250806 - satyam pisal -  initial draft for INT-1059
 * 20250908 - satyam pisal - updated mapping for batchId
 */
output application/java
---
payload map (item,index) -> {
	batchId: vars.batchId,
	transactionId: item.uniqueId
}