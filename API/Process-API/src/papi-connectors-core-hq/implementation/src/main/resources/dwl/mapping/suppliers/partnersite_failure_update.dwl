%dw 2.0
/*
 * 20250718 - soumallya dutta -  initial file draft for INT-1042
*/
output application/json
---
{
	"items": vars.errorData map (
           { "partnerName": $."Partner Name",
           "partnerSiteAlias" : $."Partner Site Alias",
		    "status": "F",
		"errorDescription" : ($."Error Description")}
     )
}