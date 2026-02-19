%dw 2.0
/*
 * 20240624 - abhishek sonavane  - original version - prepares input payload for outbound status failure records
 */
output application/java
---
payload map ({
    vendorId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})