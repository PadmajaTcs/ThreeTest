%dw 2.0
/*
 * 20250718 - soumallya dutta -  initial file draft for INT-1042
*/
output application/json
---
{
	"items": vars.errorData map (
           { "name": $."Name",
		    "status": "F",
		"errorDescription" : ($."Error Description")}
     )
}

