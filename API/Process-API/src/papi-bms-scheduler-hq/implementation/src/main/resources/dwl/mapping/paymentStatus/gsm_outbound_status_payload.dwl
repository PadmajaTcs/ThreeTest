%dw 2.0
/*
 * 20250806 - satyam pisal -  initial mapping
 */
output application/json
var filteredPayload = payload.payload filter ($ != {})
---
{
    "items": filteredPayload map ((item, index) -> {
					    "uniqueId": item.transactionId,
					    "status": item.status,
					    ("reason": item.reason) if(item.status == "F")
					    } )
}