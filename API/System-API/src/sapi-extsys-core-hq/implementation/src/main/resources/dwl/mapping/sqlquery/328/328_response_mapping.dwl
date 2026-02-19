%dw 2.0
/*
* INT 328 - Create Cost Center and Funds
* 20241002 - Marius Paraschiv + Create response based on generic template
* 20241106 - Aurelia Cadar - Added !isEmpty(azureRef..maxRecords[0]) condition for no records case
* 20250228 - Aurelia Cadar - Updated additional informations from response
* 20250312 - Marius Paraschiv + Update mapping regarding the response with new param
* 20250320 - Alex Stan + return page as number
* 20250324 - Alex Stan + use asOf generic flow
*/
output application/json skipNullOn="everywhere" 
fun structRespCostFunds(azureRef, endTime, startTime, structOf) = ( do {
        var coreRef = azureRef map ((resp, inxOf) -> resp - 'maxRecords' update { 
            case key at .'projectLastFunctionallyUpdated' -> resp.projectLastFunctionallyUpdated.timestamp
            case key at .'workplanTaskLastFunctionallyUpdated' -> resp.workplanTaskLastFunctionallyUpdated.timestamp
            case key at .'grantLastFunctionallyUpdated' -> resp.grantLastFunctionallyUpdated.timestamp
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
structRespCostFunds(payload, vars.calculateduration_endTime, vars.calculateduration_startTime, vars.eventQueryParams)
