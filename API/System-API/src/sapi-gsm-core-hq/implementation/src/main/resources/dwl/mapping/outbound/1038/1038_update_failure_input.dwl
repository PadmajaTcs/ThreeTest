%dw 2.0
/*
 * 20250708 - Shubham Singh -  initial draft for INT-1038
 * 20250905 - Shubham Singh -  payload updated
 */
output application/json
---
payload map (
    {
    "batchId" : vars.batchId,
    "poNumber" : $.documentNumber,
    "status" : $.status,
    "reason" : $.reason
    }
)