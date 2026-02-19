%dw 2.0
/*
* INT 107 - Generic Worktag
* 20250219 - Aurelia Cadar - Create query for generic worktag
*/
var baseQuery = "select 
 worktagName as accountingWorktag,
 worktagWID as accountingWorktagWID,
 worktagTypeName as worktagType,
 worktagTypeWID,
 allowedWorktagTypeName as relatedWorktagType,
 allowedWorktagTypeId as relatedWorktagTypeId,
 allowedWorktagName as allowedWorktagDefaultWorktag,
 allowedWorktagId as allowedWorktagDefaultWorktagId,
 hierarchyJSON,
 count (1) over () as maxRecords from " ++ p("azure.config.107.table")
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var taggableTypeIdFilter = if(!isEmpty(vars.eventQueryParams.taggableTypeId)) ((vars.eventQueryParams.taggableTypeId splitBy (",") map (("allowedWorktagTypeId = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var taggableTypeNameFilter = if(!isEmpty(vars.eventQueryParams.taggableTypeName)) ((vars.eventQueryParams.taggableTypeName splitBy (",") map (("allowedWorktagTypeName = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var worktagTypeIdFilter = if(!isEmpty(vars.eventQueryParams.worktagTypeId)) ((vars.eventQueryParams.worktagTypeId splitBy (",") map (("worktagTypeId = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var worktagTypeNameFilter = if(!isEmpty(vars.eventQueryParams.worktagTypeName)) ((vars.eventQueryParams.worktagTypeName splitBy (",") map (("worktagTypeName = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var whereClause = [("(" ++ taggableTypeIdFilter ++ ")") if(!isEmpty(taggableTypeIdFilter)), ("(" ++ taggableTypeNameFilter ++ ")") if(!isEmpty(taggableTypeNameFilter)), ("(" ++ worktagTypeIdFilter ++ ")") if(!isEmpty(worktagTypeIdFilter)), ("(" ++ worktagTypeNameFilter ++ ")") if(!isEmpty(worktagTypeNameFilter))]
var finalQuery = baseQuery ++ (if(!isEmpty(whereClause)) (" WHERE " ++ (whereClause joinBy " AND ")) else "") ++ " ORDER BY worktagId OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
output application/java
---
{
    query: finalQuery,
    params: {}
}