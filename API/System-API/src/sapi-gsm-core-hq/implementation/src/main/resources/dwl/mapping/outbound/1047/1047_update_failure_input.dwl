%dw 2.0
/*
 * 20250604 - jagath vasarla - initial draft for 1047
 */
output application/java
---
payload map (item,index) -> {
	batchId: item.batchId,
	vendorId: item.vendorId
}