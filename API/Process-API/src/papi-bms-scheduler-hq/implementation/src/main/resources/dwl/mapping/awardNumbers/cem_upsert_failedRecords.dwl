%dw 2.0
output application/json
/*
 * 20250604 - ramya shenoy - initial file drafted for 1071
 * 20250721 - ramya shenoy - updated dataweave to handle failed records
 * 20251103 - Paraschiv Marius - add the function regarding the fail award numbers
 */
var errorReasons = ((vars.cemUpsertResponse.items filter ((item, index) -> item.successful == false)).payload.errors) map ((item, index) -> item.message)
var passedAwardIds = if(sizeOf(vars.passedRecords)>0) vars.sfQueryResponse.externalIdC map(item,index)-> (item splitBy("_"))[2] else []
var failedAwardIds =  vars.awardIdFromGsm -- passedAwardIds
fun awardNumberStr(keys, exhange, inrs) = ( do {
    var main = keys zip exhange.items map ((item, index) -> {
        uniqueId: item.awardId[0],
        status: if(item.successful[0] == true) 'P' else 'F',
        reason: if(item.successful[0] == true) 'success' else item.exception.message[0],
    }) 
    fun option(constr) = constr filter ((rfs, ptr) -> rfs.status == inrs)
    ---
    if (keys != null and exhange.items != null) 
        option(main)
    else []
})
---
awardNumberStr(vars.gsmResponse, vars.cemUpsertResponse, 'F')