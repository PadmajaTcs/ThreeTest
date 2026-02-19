%dw 2.0
output application/json
/*
 * 20250604 - purbayansaha-who - initial file drafted for 1079
 */
var passedDoaIds = vars.sfQueryResponse.spmExternalidC map(item,index)-> (item splitBy("_"))[1]
---
passedDoaIds map ((item,index)->{
  "uniqueId": item,
  "status":  "P",
  "reason": ""
})