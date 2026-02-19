%dw 2.0
import * from dw::core::Strings
 /*
* INT 365-1 temp - Mapping file
* 20250715 - Aurelia Cadar + Mapping the update success input
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    externalId: substringAfter(encexp.External_ID__c, "CEM_INT_")
})
