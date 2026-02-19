%dw 2.0
import * from dw::util::Values
/*
 * #20250617 - Sunip Bhattacharyya - added response payload
 * #20250904 - Shubham Singh - Update logic to fix issue in email
 */
output application/json
---
(vars.workdayResponse map ((item, index) -> item ++ {"bpIntId" : Mule::p("wdBpStepUpdateInt." ++ item.payload.integrationId[0]) } 
)) filter  ($.bpIntId == payload)