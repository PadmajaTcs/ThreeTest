%dw 2.0
/*
* 20250624 - shubham singh - transform gsm generic outboundstatus
* 20250703 - shubham singh - update to poLineId field mapping
*/
output application/json
var vPayload = flatten(payload.payload)
---
{
    "items": vPayload map ((item, index) ->{
					    "poLineId" : vars.poLineId[index].poLineId,
					    "status": item.status,
					    "reason": item.reason
					} )
}