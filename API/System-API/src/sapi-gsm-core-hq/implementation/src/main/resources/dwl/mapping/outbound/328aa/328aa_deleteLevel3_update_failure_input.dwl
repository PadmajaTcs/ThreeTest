%dw 2.0
output application/java
/*
 * 20250604 - sai vanukuru - initial draft added for INT-328AA+
 */
---
payload map ({
    level3ParentCode: $.uniqueId,
    batchId: $.batchId,
    errorMsg: $.reason
})