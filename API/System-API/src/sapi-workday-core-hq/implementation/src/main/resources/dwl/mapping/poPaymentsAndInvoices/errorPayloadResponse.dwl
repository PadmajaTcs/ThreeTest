%dw 2.0
import * from utilities::errorMessages
/*
* 20250616 - shubham singh - original version - prepared error payload
*/
output application/json
---
{
		"purchaseOrderLine" : {
			"id" : vars.purchaseOrderLineId
		},
		"status" : "F",
		"reason" : error.description
}