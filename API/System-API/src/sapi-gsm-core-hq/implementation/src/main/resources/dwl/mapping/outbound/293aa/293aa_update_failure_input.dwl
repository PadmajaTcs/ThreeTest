%dw 2.0
output application/java
---
payload map ({
    piKey: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})