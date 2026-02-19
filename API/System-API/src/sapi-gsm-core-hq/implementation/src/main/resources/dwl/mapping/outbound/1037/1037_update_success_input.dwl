%dw 2.0
/*
 * 20250604 - Shubham Singh -  initial draft for INT-1037
 */
output application/json
---
vars.orgPayload map (
    {
    "batchId" : vars.batchId,
    "poLineId" : $.poLineId as Number,
    "status" : $.status
    }
)