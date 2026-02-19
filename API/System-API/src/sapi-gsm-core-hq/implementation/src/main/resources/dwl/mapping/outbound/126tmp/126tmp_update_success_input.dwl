%dw 2.0
import * from dw::core::Strings
 /*
* INT 126c temp - Mapping file
* 20250702 - Aurelia Cadar + Mapping the update success input
* 20250716 - Aurelia Cadar - Fixed externalId mapping
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    externalId: substringAfter(encexp.External_ID__c, "SPM_")
})
