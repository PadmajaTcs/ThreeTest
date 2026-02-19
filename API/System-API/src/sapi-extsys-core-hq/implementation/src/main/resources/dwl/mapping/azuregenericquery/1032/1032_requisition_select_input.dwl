%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1030
 * 20250625 -soumallya dutta-  initial draft for INT-1030
 * 20250626 -soumallya dutta-  initial draft for INT-1030
 * 20250628 -soumallya dutta-  updated number to string
 * 20250703 -soumallya dutta-  added integration mapping from 1032 to source
 */
output application/json 
---
{
	"processFlag": "0",
	"integrationIds" : [p('integrationIds.1032')] map ("'" ++ $ ++ "'") joinBy ","
}