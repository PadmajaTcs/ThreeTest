%dw 2.0
/*
* 20250616 - shubham singh - original version - prepared response payload
*/
output application/json
---
{
		"purchaseOrderLine" : {
			"id" : vars.purchaseOrderLineId
		},
		"status" : "P",
		"reason" : "Success"
}