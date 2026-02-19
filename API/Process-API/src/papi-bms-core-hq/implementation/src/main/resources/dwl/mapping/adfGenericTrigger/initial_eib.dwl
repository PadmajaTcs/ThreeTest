%dw 2.0
output application/json
/*
 * 20250724 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 */
var intId = vars.eventQueryParams.intId
---
intId match {
  case "24-2aa" -> [					
   { "name": "projects", "WDID": null, "eibstatus": "not started", "order": 1},					
   { "name": "projectRoles", "WDID": null, "eibstatus": "not started", "order": 2} ]
  case "25-2aa"  ->  [					
   {"name": "organization", "WDID": null, "eibstatus": "not started", "order": 1},					
   { "name": "worktags", "WDID": null, "eibstatus": "not started", "order": 2} 	,			
   { "name": "taskRoles", "WDID": null, "eibstatus": "not started", "order": 3}   ]
  else -> "invalid integration Id"
}