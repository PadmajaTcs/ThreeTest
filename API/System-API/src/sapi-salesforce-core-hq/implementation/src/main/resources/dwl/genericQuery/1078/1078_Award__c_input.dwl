%dw 2.0
output application/java
/*
 * 20250605 - ramya shenoy - initial file drafted for 1078
 * 20250612 - purbayan saha - updated file drafted for 1078
 */
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}