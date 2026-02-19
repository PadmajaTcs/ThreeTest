%dw 2.0
/*
* 20250708 - shubham singh - original version - prepared response payload
*/
output application/json
---
{
		"documentNumber" : vars.documentNumber,
		"status" : "P",
		"reason" : "Success"
}