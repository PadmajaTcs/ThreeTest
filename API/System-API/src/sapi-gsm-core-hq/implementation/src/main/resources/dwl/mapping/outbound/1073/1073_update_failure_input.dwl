%dw 2.0
output application/java
---
payload map ({
    awardId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})