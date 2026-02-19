%dw 2.0
import * from dw::core::Strings
 /*
* INT 126c temp - Mapping file
* 20250702 - Aurelia Cadar + Mapping the update failure input
* 20250716 - Aurelia Cadar - added errorMessage field
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    externalId: substringAfter(encexp.payload.External_ID__c, "SPM_"),
    errorMessage: encexp.error
})
