output application/json
/*
 * 20240625 - sai vanukuru - original version - maps response in generic gsm outbound schema
 */
var errorReason = "Error while updating the record to CVENT."
---
{
    "items": payload map ((item, index) ->{
					    "uniqueId": item.uniqueId,
					    "status": item.status,
					    ("reason": errorReason) if(item.status == "F")
					} )
}