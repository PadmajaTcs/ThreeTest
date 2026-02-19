%dw 2.0
output application/json
---
(vars.raasoutput filter(value)->(value.inactive_current == "1")) map{
    "WID2": $.WID2,
    "project_id": $.project_id,
    "project_name": $.project_name
    

}