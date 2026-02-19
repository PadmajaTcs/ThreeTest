%dw 2.0
/*
 * 20250709 -ankush goel-  initial draft for INT-1034
 */
output application/json 
---
{
	"processFlag": "0",
	"integrationIds" : [p('integrationIds.1034')] map ("'" ++ $ ++ "'") joinBy ","
}