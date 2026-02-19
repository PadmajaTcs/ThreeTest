%dw 2.0
/*
 * 20250829 - Aurelia Cadar - Query file
 * 20260106 - Jerome Carton - changed apps.po_vendors with apps.ap_suppliers
 */
output application/json
var inClause = (payload.batchId map ":arg$$" reduce ((item, accumulator) -> accumulator ++ ", " ++ item))
---
{  
     "inClause" : 
     (payload.batchId map ":arg$$" reduce ((item, accumulator) -> accumulator ++ ", " ++ item)),
    "inputParameters" : payload.batchId map {
"arg$$" : $
} reduce ((item, accumulator = {}) -> item ++ accumulator),
"query": "select vendor_id, VENDOR_TYPE_LOOKUP_CODE from apps.ap_suppliers where vendor_id IN (" ++ inClause ++ ")"
}