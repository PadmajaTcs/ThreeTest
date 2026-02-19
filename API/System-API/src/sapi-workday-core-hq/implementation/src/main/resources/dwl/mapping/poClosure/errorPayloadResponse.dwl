%dw 2.0
import * from utilities::errorMessages
/*
* 20250708 - shubham singh - original version - prepared error payload
* 20240827 - shubham singh - error reason updated
*/
output application/json
---
{
		"documentNumber" : vars.documentNumber,
		"status" : "F",
		"reason" : error.errorMessage.payload.'Envelope'.'Body'.'Fault'.'faultstring' default error.description
}