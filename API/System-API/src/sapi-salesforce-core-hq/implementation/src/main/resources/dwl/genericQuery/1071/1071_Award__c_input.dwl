%dw 2.0
output application/java
/*
 * 20250604 - ramya shenoy - initial file drafted for 1071
 * 20250612 - purbayan saha - updated file drafted for 1071
 */
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}