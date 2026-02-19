%dw 2.0
/*
 * 20250721 - jagath vasarla -  initial draft for INT-1041
 */
output application/java
---
payload map (item,index) -> {
	batchId: vars.batchId,
	contactIdRef: item.contactIdRef,
	errorMesg: item.reason
}