%dw 2.0
output application/java
/*
 * 20250604 - purbayansaha-who - initial file drafted for INT-1079
 */
---
payload map ({
    doaId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})