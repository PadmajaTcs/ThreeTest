%dw 2.0
/*
* INT 341 - Mapping file Cities
* 20240426 - Marius Paraschiv + Mapping payload request
* 20240619 - Marius Paraschiv + Update mapping for page and size
* 20241126 - Marius Paraschiv + Update mapping without country, travelers and itineraries fields
*/
output application/json
var query = vars.eventQueryParams
---
{
    Filters: {
        Page: vars.page - 1,
        PageSize: vars.size,
        AfterUpdateDate: query.afterUpdateDate
    },
    Blocks: {
        BaseInfo: query.baseInfo,
        TotalRecordCount: query.totalRecordCount
    }
}