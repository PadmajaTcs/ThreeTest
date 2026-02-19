%dw 2.0
/*
* INT 365-1 Temp - Mapping file for attachment report
* 20250715 - Aurelia Cadar + Mapping the payload to csv output
* 20251211 - Aurelia Cadar - 
*/
output application/csv
---
payload.items map ((item, index) -> {
    BATCH_ID: vars.batchId,
    EXTERNAL_ID: item.payload.External_ID__c,
    STG_STATUS: 'F',
    ERROR_MSG: item.error
}) default []

