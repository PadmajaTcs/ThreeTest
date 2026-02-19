%dw 2.0
/*
* INT 367 - Duty Station - Custom Orgaqnization
* 20241212 - Aurelia Cadar - Create query for custom organization
* 20250131 - Aurelia Cadar- Added effectiveDate filter
*/
var table = if(vars.eventQueryParams.source == "change") p("azure.config.367.tableDelta") else p("azure.config.367.table")
var baseQuery = "select *, count (1) over () as maxRecords from " ++ table
var events = ["startDate", "lastFunctionallyUpdated", "effectiveDate"]
var params = vars.eventQueryParams filterObject ((params, notion, knowIn) -> !isBlank(params)) mapObject (costs, level) ->
        ((level): costs) if (events contains level as String)
var whereClause = [("startDate >= :startDate") if (!isEmpty(vars.eventQueryParams.startDate)), ("lastFunctionallyUpdated >= :lastFunctionallyUpdated") if (!isEmpty(vars.eventQueryParams.lastFunctionallyUpdated)), ("effectiveDate >= :effectiveDate") if (!isEmpty(vars.eventQueryParams.effectiveDate))]
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var finalQuery = baseQuery ++ (if(!isEmpty(whereClause)) (" where " ++ (whereClause joinBy (" AND "))) else "") ++ " ORDER BY organizationByID OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
output application/java
---
{
    query: finalQuery,
    params: params
}