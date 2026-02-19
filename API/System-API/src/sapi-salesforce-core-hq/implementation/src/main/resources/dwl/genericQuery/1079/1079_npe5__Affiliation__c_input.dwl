%dw 2.0
output application/java
/*
 * 20250604 - purbayan saha - initial file drafted for INT-1079
 * 20250612 - purbayan saha - updated file drafted for INT-1079
 */
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}