%dw 2.0
output application/java
/*
 * 20250617 - ramya shenoy - initial file drafted for 103 AA+
 
 */
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}