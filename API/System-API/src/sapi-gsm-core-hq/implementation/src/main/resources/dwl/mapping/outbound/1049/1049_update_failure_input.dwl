%dw 2.0
/*
 * 20240604 - satyam pisal - original version - prepares input payload for outbound status failure records
 */
output application/java
---
payload map ({
    cventId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})