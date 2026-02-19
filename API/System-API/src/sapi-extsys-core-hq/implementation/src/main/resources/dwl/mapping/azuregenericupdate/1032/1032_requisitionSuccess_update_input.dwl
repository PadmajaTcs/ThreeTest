%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1030
 * 20250625 -soumallya dutta-  initial draft for INT-1030
 * 20250702 -soumallya dutta-  updated batchId field dwl
 */
output application/java
---
payload.batchId map ({
	"batchId": $
})