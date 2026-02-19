%dw 2.0
/*
 * 20250604 - Shubham Singh -  initial draft for INT-1037
 * 20250718 - Shubham Singh -  reason added in error message
 * 20250905 - Shubham Singh -  payload updated
 */
output application/json
---
payload map (
    {
    "batchId" : vars.batchId,
    "poLineId" : $.poLineId as Number,
    "status" : $.status,
    "reason" : $.reason
    }
)