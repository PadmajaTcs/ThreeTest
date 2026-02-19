%dw 2.0
/*
 * 20250604 - ramya shenoy - initial file drafted for 103 AA+
 * 20250730 - ramya shenoy - update to filter the data where awardId is not null and error scenario
 * 20250811 - ramya shenoy - updated dataweave to handle error scenario
 * 20250909 - ramya shenoy - updated dataweave to handle pooled awards CR#4003
 * 20251103 - Paraschiv Marius - update the mapping regarding used gsm cases
 */
output application/json
var id = vars.id
var eventType = vars.eventType
---
if (vars.gsmInboundResponse == []) 
	["id": id]
else if ( !(isEmpty(vars.gsmInboundResponse.errorMessage)) ) (if ( !isEmpty(vars.gsmInboundResponse filter ((it, ind) -> it.objectType == 'XXWHO_CEM_AWARD_CREATION_STG')) ) (vars.gsmInboundResponse filter ((it, ind) -> it.objectType == 'XXWHO_CEM_AWARD_CREATION_STG')) map((item, index) -> 
{
	"id": id,
	(item)
})
else
[{
	"id": id
}])
else if(!(eventType == "CEM_Award_Update"))
(vars.gsmInboundResponse filter ((it, ind) -> it.awardId != null)) map((item, index) -> 
{
	"id": id,
	(item)
})
else
vars.gsmInboundResponse  map ((item, index) -> 
{
    "id": id,
    (item)
}
)