%dw 2.0
output application/java
---
{
	"id": payload.id map ("'" ++ $ ++ "'") joinBy ","
}