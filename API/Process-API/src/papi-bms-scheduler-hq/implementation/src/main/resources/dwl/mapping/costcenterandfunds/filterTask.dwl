%dw 2.0
output application/json
var Id = vars.hierarchy.*level2.shortCode
---
Id map{
    "proj_id": $,
    "task" : (vars.task filter(item)-> item.Reference_ID contains $)
}


