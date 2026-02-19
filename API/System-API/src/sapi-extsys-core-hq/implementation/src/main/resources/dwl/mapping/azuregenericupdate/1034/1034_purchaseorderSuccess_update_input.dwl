%dw 2.0
/*
 * 20250709 -ankush goel-  initial draft for INT-1034
 */
output application/java
---
payload.batchId map ({
	"batchId": $
})