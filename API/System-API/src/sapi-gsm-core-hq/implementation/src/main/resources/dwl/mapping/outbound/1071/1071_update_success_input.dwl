%dw 2.0
output application/java
/*
* 20250612 - purbayansaha - initial file drafted for INT-1071
*/
---
vars.orgPayload map ({
    awardId: $.uniqueId,
    batchId: vars.batchId
})