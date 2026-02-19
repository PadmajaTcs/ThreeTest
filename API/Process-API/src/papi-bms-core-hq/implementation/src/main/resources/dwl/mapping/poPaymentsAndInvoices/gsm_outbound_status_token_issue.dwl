%dw 2.0
/*
* 20251203 - ankush goel - added to handle token failure issue
*/
output application/json
---
payload map((item, index) ->
{
		"purchaseOrderLine" : {
			"id" : item.purchaseOrderLine.id,
		},
		"status" : "F",
		"reason" : error.description default "Unknown Error"
})
