%dw 2.0
output application/java
---
payload map ({
    orgCode: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})