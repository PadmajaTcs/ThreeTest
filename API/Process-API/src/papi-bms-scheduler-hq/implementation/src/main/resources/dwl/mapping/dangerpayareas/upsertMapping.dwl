%dw 2.0
output application/json skipNullOn="everywhere"
var code = payload...shortCode
var level1 = [payload.level1] 
---
(level1 ++ (valuesOf(payload)[1 to -1] map (item,index) ->item ++ {"parentCode": code[index]
  })) map{
   "sourceId": $.WID default "",
   "typeObject": p('syncdangerpayareas.typeObject'),
   "data":{
       "listId": p('syncdangerpayareas.listId'),
       "parentCode": $.parentCode,
       "shortCode": $.shortCode,
       "value": $.value
       
   }
}