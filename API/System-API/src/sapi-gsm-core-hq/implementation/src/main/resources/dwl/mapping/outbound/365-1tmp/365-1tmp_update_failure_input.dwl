%dw 2.0
import * from dw::core::Strings
 /*
* INT 126c temp - Mapping file
* 20250715 - Aurelia Cadar + Mapping the update failure input
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    externalId: substringAfter(encexp.payload.External_ID__c, "CEM_INT_"),
    errorMessage: encexp.error
})
