%dw 2.0
/*
 * 20250604 - jagath vasarla -  initial draft for INT-1046 and 1047
 */
output application/json
---
{
    "items": payload.payload map ((item, index) -> {
					    "uniqueId": item.userEmail,
					    "status": item.status,
					    "reason": item.reason,
					    "vendorId": item.vendorId,
					    "userTruncated": item.userTruncated,
					    "batchId": vars.eventQueryParams.batchId
					    } )
}