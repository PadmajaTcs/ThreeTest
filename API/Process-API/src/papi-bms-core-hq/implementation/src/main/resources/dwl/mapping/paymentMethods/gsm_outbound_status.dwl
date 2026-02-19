%dw 2.0
output application/json
/*
 * 20250603 - sai vanukuru - inital file drafted for INT-293AA+
 */
var res = payload.payload
---
{
    "items": res map ((item, index) ->{
					    "uniqueId": item.sourceId,
					    "status": if(item.status == "success") "P"  else "F",
					    "reason": item.error
					} )
}