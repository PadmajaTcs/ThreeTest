%dw 2.0
/*
 * 20250611 - jagath vasarla -  initial draft for INT-1050
 */
output application/json
---
{
    "items": payload.payload map ((item, index) -> {
					    "userEmail": item.userEmail,
					    "status": item.status,
					    "reason": item.reason,
					    "userTruncated": item.userTruncated,
					    "batchId": vars.eventQueryParams.batchId
					    } )
}