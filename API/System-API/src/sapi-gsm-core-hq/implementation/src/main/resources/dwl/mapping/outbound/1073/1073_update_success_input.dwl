%dw 2.0
output application/java
---
vars.orgPayload map ({
    awardId: $.uniqueId,
    batchId: vars.batchId
})