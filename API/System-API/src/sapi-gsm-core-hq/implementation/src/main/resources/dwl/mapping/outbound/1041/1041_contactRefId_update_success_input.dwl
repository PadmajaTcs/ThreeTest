%dw 2.0
/*
 * 20250721 - jagath vasarla -  initial draft for INT-1041
 */
output application/json
---
vars.orgPayload map (item,index) -> {
	batchId: vars.batchId,
	contactIdRef: item.contactIdRef
}