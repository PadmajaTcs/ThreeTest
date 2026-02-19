%dw 2.0
output application/json
---
{
	"deliveryInstINT490Status": {
		"id": if ( vars.requestPayload.gsmStatus == "1" ) "pass" else "fail"
	}
}