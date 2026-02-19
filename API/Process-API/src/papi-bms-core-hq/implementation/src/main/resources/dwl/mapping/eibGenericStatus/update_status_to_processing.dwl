%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 */
var order = (vars.wdIdOrder.wdOrder) + 1
var wdId = payload.WDID[0]
var eib = vars.objStoreResponse.objectproperties.eibs
var processingEib = vars.objStoreResponse.objectproperties.eibs filter ((item, index) -> item.order == order)
var updatedStatus = processingEib[0]  update {
    case .eibstatus -> "Processing"
    case .WDID -> wdId
}
var updatedEib = eib map ((item, index) -> 
if((index +1) == order) updatedStatus else item
)
---
vars.objStoreResponse update {
    case .objectproperties.eibs -> updatedEib
}