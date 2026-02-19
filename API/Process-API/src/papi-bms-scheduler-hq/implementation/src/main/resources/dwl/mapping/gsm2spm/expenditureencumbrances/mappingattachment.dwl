%dw 2.0
/*
* INT 27AA - Mapping file Sync expenditure encumbrances
* 20250617 - Marius Paraschiv + Mapping the payload to csv output
* 20250625 - Marius Paraschiv + Update the mapping for payload to csv output
*/
output application/csv
---
payload.items map ((item, index) -> {
    BATCH_ID: vars.batchId,
    GSM_FS_LINE_ID: item.payload.SPM_ExternalID__c,
    CMT_NUMBER: item.payload.SPM_DocumentName__c,
    STG_STATUS: 'F',
    ERROR_MSG: item.error
}) 

