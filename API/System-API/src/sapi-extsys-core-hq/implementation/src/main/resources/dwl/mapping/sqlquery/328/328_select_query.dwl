%dw 2.0
/*
* INT 328 - Create Cost Center and Funds
* 20241002 - Marius Paraschiv + Create mapping for cost center and funds
* 20241106 - Aurelia Cadar - Added "projectStatusOfProjectEvent", "grantInactive", "workplanTaskActive" in the events array
* 						   - Added notEqualAll parameter to create the query with all received parameters not equal with their specified value
* 						   - Added orClauseAll parameter to add "OR" instead of "AND" between all where conditions
* 20241224 - Aurelia Cadar - Removed pk
*/
output application/java
fun costCenterFunds(costFundsRef) = ( do {
    var baseQuery = "SELECT
costCenterReferenceID as costCenterReferenceId, 
costCenterCode, costCenterName, 
regionReferenceID as regionReferenceId, 
regionName, 
projectReferenceID as projectReferenceId,
projectName, projectBiennium, 
projectStartDate, 
projectEndDate,
projectLastFunctionallyUpdated, 
projectStatusOfProjectEvent, 
projectCompany, 
projectCompanyName, 
topTaskReferenceID as topTaskReferenceId,
topTaskName, 
strategicOutputReferenceID as strategicOutputReferenceId, 
workplanTaskType, 
workplanTaskSubtype, 
workplanTaskReferenceID as workplanTaskReferenceId, 
workplanTaskCode, 
workplanTaskName, 
workplanTaskNumber, 
workplanTaskLastFunctionallyUpdated, 
workplanTaskActive,
grantReferenceID as grantReferenceId, 
grantLastFunctionallyUpdated, 
grantName, 
grantInactive, 
fundReferenceID as fundReferenceId, 
count (1) over () as maxRecords FROM [INT328].[MS_costCenterFund]"
    var events = ["pk","projectReferenceId","workplanTaskName","grantReferenceId","costCenterReferenceId","grantName","workplanTaskNumber","projectName","costCenterName", "projectStatusOfProjectEvent", "grantInactive", "workplanTaskActive"]
    var params = costFundsRef filterObject ((params, notion, knowIn) -> !isBlank(params)) mapObject (costs, level) ->
        ((level): costs) if (events contains level as String) 
    var conditions = ((params filterObject ((attributes, points, ofsetPo) -> !isBlank(attributes)) mapObject ((notions, plans, refIdx) ->
        {worker : (plans) ++ (if(vars.eventQueryParams.notEqualAll == "true") " != :" else " = :") ++ (plans)})).*worker)
    var pagesize = (costFundsRef.pageSize default "100") as Number
    var page = ((costFundsRef.page default "1") as Number - 1) * pagesize
    var whereClause = if (!isEmpty(conditions) and sizeOf(conditions) > 0) " WHERE " ++ (if(vars.eventQueryParams.orClauseAll == "true") (conditions joinBy " OR ") else (conditions joinBy " AND ")) else ""
    var finalQuery = baseQuery ++ whereClause ++ " ORDER BY costCenterReferenceID OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
    ---
    {
        query: finalQuery,
        params: params
    }
})
---
costCenterFunds(vars.eventQueryParams)
