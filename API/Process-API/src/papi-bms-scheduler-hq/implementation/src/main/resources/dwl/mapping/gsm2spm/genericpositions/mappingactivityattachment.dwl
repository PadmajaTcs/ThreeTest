%dw 2.0
/*
* INT 366-1 Temp - Mapping file for attachment report
* 20250724 - Aurelia Cadar + Mapping the payload to csv output
* 20251210 - Aurelia Cadar - Removed azure err records
*/
output application/csv
---
payload.items map ((item, index) -> {
    BATCH_ID: vars.batchId,
    EXTERNAL_ID: item.payload.SPM_ExternalID__c,
    STG_STATUS: 'F',
    ERROR_MSG: item.error
}) default []

