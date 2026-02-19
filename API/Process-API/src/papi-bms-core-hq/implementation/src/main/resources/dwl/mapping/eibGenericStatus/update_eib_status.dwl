%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 * 20250805 - ramya shenoy - updated tenant
 */
var order = vars.wdIdOrder.wdOrder
var status = payload.status2
var tenant = payload.tenant
var eib = vars.objStoreResponse.objectproperties.eibs
var processingEib = vars.objStoreResponse.objectproperties.eibs filter ((item, index) -> item.eibstatus == "Processing")
var updatedStatus = processingEib[0]  update {
	case .eibstatus -> status
}
var updatedEib = eib map ((item, index) -> 
if ( (index +1) == order ) updatedStatus else item
)
---
vars.objStoreResponse  update {
	case .objectproperties.eibs -> updatedEib
    case .objectproperties.secondaryScheduler -> if ( status != "Completed" ) "inactive" else $
    case .objectproperties.notifyEibError -> if ( status != "Completed" ) true else $
    case .objectproperties.tenant -> tenant
}