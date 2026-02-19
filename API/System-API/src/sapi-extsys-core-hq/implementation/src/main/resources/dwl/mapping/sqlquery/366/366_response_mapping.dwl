%dw 2.0
/*
* INT 366 - Generic Positions
* 20241211 - Aurelia Cadar - Create response based on generic template
* 20250312 - Aurelia Cadar - Added effectiveDate
* 20250320 - Alex Stan + return page as number
* 20250324 - Alex Stan + use asOf generic flow
*/
output application/json
fun structRespCostFunds(azureRef, endTime, startTime, structOf) = ( do {
        var coreRef = azureRef map ((resp, inxOf) -> resp - 'maxRecords' update { 
            case key at .'lastFunctionallyUpdated' -> resp.lastFunctionallyUpdated.timestamp
            case key at .'effectiveDate' -> resp.effectiveDate.timestamp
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
