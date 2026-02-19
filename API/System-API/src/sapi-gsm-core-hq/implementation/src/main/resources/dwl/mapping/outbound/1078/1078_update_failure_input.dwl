%dw 2.0
output application/java
/*
 * 20250605 - ramya shenoy - initial file drafted for 1078
 */
---
payload map ({
    awardId: $.uniqueId,
    batchId: vars.batchId,
    errorMsg: $.reason
})