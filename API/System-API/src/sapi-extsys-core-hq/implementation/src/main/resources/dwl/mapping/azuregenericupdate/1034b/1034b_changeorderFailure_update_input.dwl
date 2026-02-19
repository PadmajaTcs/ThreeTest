%dw 2.0
/*
 * 20260115 -ankush goel-  initial draft for INT-1034b
 */
output application/java
---
payload.batchId map ({
	"batchId": $
})