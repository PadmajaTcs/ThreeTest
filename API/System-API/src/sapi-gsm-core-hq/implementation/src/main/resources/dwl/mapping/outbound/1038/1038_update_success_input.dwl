%dw 2.0
/*
 * 20250708 - Shubham Singh -  initial draft for INT-1038
 * 20250903 - Shubham Singh - document number changed to varchar
 */
output application/json
---
vars.orgPayload map (
    {
    "batchId" : vars.batchId,
    "poNumber" : $.documentNumber,
    "status" : $.status
    }
)