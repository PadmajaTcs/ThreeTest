%dw 2.0
output application/json
/*
 * 20250717 - soumallya dutta - email conversion for 1042
 */
---
{
	"items": vars.errorData map (
           { "partnerName": $."Partner Name",
           "vendorSiteId" : $."Vendor Site Id",
		    "status": "F",
		"errorDescription" : ($."Error Description")}
     )
}