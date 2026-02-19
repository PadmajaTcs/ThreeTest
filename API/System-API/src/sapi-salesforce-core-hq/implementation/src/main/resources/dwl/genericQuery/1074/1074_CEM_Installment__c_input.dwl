%dw 2.0
output application/java
/*
 * 20250819 - ramya shenoy - initial file drafted for 1074
 */
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}