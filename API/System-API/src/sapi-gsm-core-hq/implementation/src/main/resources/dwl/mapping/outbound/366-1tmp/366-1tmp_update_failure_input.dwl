%dw 2.0
import * from dw::core::Strings
 /*
* INT 366-1 temp - Mapping file
* 20250722 - Aurelia Cadar + Mapping the update failure input
*/
output application/java
---
payload map ((encexp, ins) -> {
    batchId: vars.batchId,
    externalId: substring(encexp.payload.SPM_ExternalID__c, 4, sizeOf(encexp.payload.SPM_ExternalID__c)),
    errorMessage: encexp.error
})
