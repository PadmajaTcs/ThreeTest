%dw 2.0
output application/json skipNullOn = "everywhere"
var active_grants = vars.grants filter(value)-> value.grant_status == "0"
---
vars.worktags map{
	"WDID": if((active_grants filter(item)-> item.grant_id == $.grant_id).WDID4[0] != null) (active_grants filter(item)-> item.grant_id == $.grant_id).WDID4[0]
	        else null,
	"parentCode": vars.L3_task.shortCode,
	"shortCode":if(!isEmpty(active_grants filter(item)-> item.grant_id == $.grant_id)) $.grant_id else null,
	"value": if((active_grants filter(item)-> item.grant_id == $.grant_id).grant_name[0] !=null) (active_grants filter(item)-> item.grant_id == $.grant_id).grant_name[0]
	         else null
}