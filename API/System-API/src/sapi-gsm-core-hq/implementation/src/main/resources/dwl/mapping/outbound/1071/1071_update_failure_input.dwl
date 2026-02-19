%dw 2.0
output application/java
/*
 * 20250604 - ramya shenoy - initial file drafted for 1071
 */
---
payload map ({
    awardId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})