%dw 2.0
output application/json
var code = payload...shortCode
var level1 = [payload.level1]
---
level1 ++ (valuesOf(payload)[1 to -1] map (item,index) ->item ++ {"parentCode": code[index]})