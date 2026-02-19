%dw 2.0
/*
 * 20240625 - sai vanukuru - original version - prepares input payload for outbound status failure records
 */
output application/java
---
payload map ({
    vendorId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})