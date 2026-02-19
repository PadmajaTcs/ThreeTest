%dw 2.0
output application/json
/*
 * 20250704 - ramya shenoy - inital file drafted for INT-24-2-AA+ and INT-25-2-AA+
 */
---
(vars.objStoreResponse[0] - "debugInfoAtUpdateTime" - "debugInfoAtCreationTime" - "uid" - "dateadded")  update {
    case .objectproperties.counter -> $ + 1
}