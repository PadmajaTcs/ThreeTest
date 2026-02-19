%dw 2.0
/*
* INT 107 - Generic Worktag
* 20250220 - Aurelia Cadar + Create response based on generic template
* 20250320 - Alex Stan + return page as number
* 20250324 - Alex Stan + use asOf generic flow
*/
output application/json
fun structRespGenWorktag(azureRef, endTime, startTime, structOf) = ( do {
        var coreRef = azureRef map ((resp, inxOf) ->  { 
            accountingWorktag:  resp.accountingWorktag,
            accountingWorktagWID: resp.accountingWorktagWID,
            worktagType: resp.worktagType,
            worktagTypeWID: resp.worktagTypeWID,
            hierarchy: read(resp.hierarchyJSON, "application/json") default null,
            relatedWorktag: {
            	relatedWorktagType: resp.relatedWorktagType,
            	relatedWorktagTypeId: resp.relatedWorktagTypeId,
            	worktags: {
            		allowedWorktagDefaultWorktag: resp.allowedWorktagDefaultWorktag,
            		allowedWorktagDefaultWorktagId: resp.allowedWorktagDefaultWorktagId
            	}
            }
            
        }) 
        var defaultdate = now()
    ---
    {
        duration: ((endTime default defaultdate) - (startTime default defaultdate)),
        totalRecords: azureRef..maxRecords[0] default 0,
        page: structOf.page as Number,
        pageSize: sizeOf(coreRef),
        totalPages: if(!isEmpty(azureRef..maxRecords[0])) ceil((azureRef..maxRecords[0]) / structOf.pageSize) else 0,
        asOf: vars.asoftimestampfile,
        data: coreRef
    }}
)
---
structRespGenWorktag(payload, vars.calculateduration_endTime, vars.calculateduration_startTime, vars.eventQueryParams)
