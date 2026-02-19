%dw 2.0
/*
 * 20250713 - soumallya dutta -  initial draft for INT-1042
 */
output application/json
---
payload map (
    {
    "batchId" : vars.batchId,
    "partnerSiteAlias" : $.partnerSiteAlias,
    "errorDescription" : $.errorDescription,
    "partnerName" : $.partnerName
    }
)

