%dw 2.0
import * from dw::core::Strings
 /*
* INT 1106-2 - Mapping file
* 20250925 - Aurelia Cadar + Mapping the update failure input
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    staffNumber: encexp.staffNumber,
    errorMessage: encexp.errorMessage
})
