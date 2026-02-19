%dw 2.0
/*
 * 20240609 - abhishek sonavane - original version - maps in generic gsm outbound schema
 */
output application/json
---
{
	"items":vars.gsmStatusUpdate
}