%dw 2.0
output application/json
/*
 * 20250604 - purbayansaha-who - initial file drafted for 1079
 * 20250721 - ramya shenoy - updated dataweave to handle failed records
 */
var errorReasons = ((vars.spmUpsertResponse.items filter ((item, index) -> item.successful == false)).payload.errors) map ((item, index) -> item.message)
var passedDoaIds = if(sizeOf(vars.passedRecords)>0) vars.sfQueryResponse.'spmExternalidC' map(item,index)-> (item splitBy("_"))[1] else []
var failedDoaIds =  vars.doaIdFromGsm -- passedDoaIds
---
failedDoaIds map ((item,index)->{
  "uniqueId": item,
  "status":  "F",
  "reason": errorReasons[index] joinBy(' || ')
})