%dw 2.0
import * from dw::core::Strings
 /*
* INT 1106-2 - Mapping file
* 20250925 - Aurelia Cadar + Mapping the update success input
* 20251003 - Aurelia Cadar - filter by "P" status
*/
output application/java
---
(vars.orgPayload filter ($.status == "P")) map ((encexp, ins) -> {
    batchId: vars.batchId,
    staffNumber: encexp.staffNumber
})
