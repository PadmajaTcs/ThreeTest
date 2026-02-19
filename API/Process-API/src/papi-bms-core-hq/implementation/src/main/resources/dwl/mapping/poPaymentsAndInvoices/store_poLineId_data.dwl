%dw 2.0
/*
* 20250624 - shubham singh - Inital draft for INT-1037
*/
output application/json
var tempPayload = payload groupBy($.poLineId)
---
tempPayload pluck ((value, key, index) -> 
    {
    "poLineId" : value[0].poLineId
    }
)