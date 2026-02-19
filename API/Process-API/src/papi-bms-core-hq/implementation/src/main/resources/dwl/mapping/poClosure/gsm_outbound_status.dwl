%dw 2.0
/*
* 20250708 - shubham singh - transform gsm generic outboundstatus
*/
output application/json
var vPayload = flatten(payload.payload)
---
{
    "items": vPayload map ((item, index) ->{
					    "documentNumber" : item.documentNumber,
					    "status": item.status,
					    "reason": item.reason
					} )
}