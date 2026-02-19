%dw 2.0
/*
 * 20250604 - ramya shenoy - initial file drafted for 1074
 * 20251027 - Paraschiv Marius - update the mapping regarding used cases
 */
output application/json
---
if (vars.gsmInboundResponse == []) 
	["id": vars.id]
else
vars.gsmInboundResponse map((item, index) -> 
{
    "id": vars.id,
    (item)
})
