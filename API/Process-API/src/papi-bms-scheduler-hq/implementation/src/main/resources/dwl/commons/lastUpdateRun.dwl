%dw 2.0
/*
* File: src/main/resources/dwl/commons/lastUpdateRun.dwl
* 20240711 - Marius Paraschiv + Function mapping object store
* 20240716 - Marius Paraschiv + Add output type
*/
output application/json
fun timeRunObj(updateRef, timeRef) = {(if (!isBlank(updateRef)) {
    data: updateRef as Date }
else {
    data: if (!isBlank(timeRef))
            timeRef as Date
        else
            now() as Date
        }
    )
}
---
timeRunObj(vars.eventQueryParams.lastupdate, payload.objectproperties.lastdatetimerun[0]).data