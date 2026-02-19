%dw 2.0
 /*
* INT 27 - Mapping file Sync expenditure encumbrances
* 20250616 - Marius Paraschiv + Mapping the update success input
*/
output application/java
---
payload map ((encexp, ins) -> {
    BATCH_ID: vars.batchId,
    GSM_FS_LINE_ID: encexp.payload.SPM_ExternalID__c,
    STATUS_FLAG: 'F',
    ERROR_MESSAGE: encexp.error
})
