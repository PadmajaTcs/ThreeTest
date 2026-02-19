%dw 2.0
output application/json skipNullOn="everywhere"
var code = payload..shortCode[0 to 2]
var level1 = [payload.level1]
//14062024-bugfix-95448- removed extra variable(acc) which was preventing in saving complete response 
---
level1 ++ (flatten(valuesOf(payload))[1 to -1] map (item,index) ->item ++ {"parentCode": code[index] default code[2]
  }) map{
   "sourceId":(vars.dataForUpsert filter(item)->$.orgName == item.orgName).organizationId[0] default "",
   "typeObject": p('orgUnitHierarchy.typeObject'),
   "data":{
       "listId": p('orgUnitHierarchy.listId'),
       "parentCode": $.parentCode,
       "shortCode": $.shortCode,
       "value": $.orgName
       
   }
}