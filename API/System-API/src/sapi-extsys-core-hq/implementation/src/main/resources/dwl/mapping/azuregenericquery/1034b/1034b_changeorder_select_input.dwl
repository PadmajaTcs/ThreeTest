%dw 2.0
/*
 * 20260115 -ankush goel-  initial draft for INT-1034
 */
output application/json 
---
{
	"processFlag": "0",
	"integrationIds" : [p('integrationIds.1034b')] map ("'" ++ $ ++ "'") joinBy ","
}