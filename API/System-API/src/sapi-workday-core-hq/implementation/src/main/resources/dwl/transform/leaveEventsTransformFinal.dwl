%dw 2.0
output application/json
var payload1 = vars.absence ++ vars.timeOff
/*
* Transform Final
* 2023-06-27 + Dario Diaz + Mapping the same Staff number to concatenate leave fields
* 2024-04-05 Leonardo Fernandes updated to response as Camel case format
*/
---
valuesOf(payload1 groupBy ((item, index) -> item.staffNumber)) 
    map ((group, index) -> {
    "staffNumber": group[0].staffNumber,
    "personId": group[0].personId,
    "leave": flatten(group.leave)
})