%dw 2.0
/*
 * 20250718 - snehith pabba - initial draft for 1043
 */
output application/java
---
vars.orgPayload map ({
    errorMessage: $.errorMessage,
    batchId: vars.batchId,
    itemName: $.itemName
})