%dw 2.0
/*
* INT 126c Temp - Mapping file for attachment report
* 20250701 - Aurelia Cadar + Mapping the payload to csv output
* 20250715 - Aurelia Cadar - Fixed mapping
* 20250716 - Aurelia Cadar - Added azure error records
* 20251205 - Aurelia Cadar - Removed adf err records and spm unavailable records
*/
output application/csv
---
payload.items map ((item, index) -> {
    BATCH_ID: vars.batchId,
    EXTERNAL_ID: item.payload.External_ID__c,
    STG_STATUS: 'F',
    ERROR_MSG: item.error
}) default []