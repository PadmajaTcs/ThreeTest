%dw 2.0
output application/json
/*
 * 20250605 - ramya shenoy - initial file drafted for 1078
 * 20251029 - Paraschiv Marius - add the function regarding the pass award closures
 */
var passedAwardIds = vars.sfQueryResponse.externalIdC map(item,index)-> (item splitBy("_"))[2]
fun awardClosures(award, message, point) = ( do {
    var main = award zip message.items map ((item, index) -> {
        uniqueId: item.awardId[0],
        status: if(item.successful[0] == true) 'P' else 'F',
        reason: if(item.successful[0] == true) 'success' else item.exception.message[0],
    }) 
    fun state(status) = status filter ((pts, rns) -> pts.status == point)
    ---
    if (award != null and message.items != null) 
        state(main)
    else []
})
---
awardClosures(vars.gsmResponse, vars.cemUpsertResponse, 'P')
