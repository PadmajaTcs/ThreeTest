%dw 2.0
/*
* INT 366 - Generic Positions
* 20241211 - Aurelia Cadar - Create mapping for generic positions
* 20250312 - Aurelia Cadar - Added effectiveDate and removed currentPositionEffectiveDate
*/
fun mapstaffingStatus (parameter) =
parameter match {
	case "filled" -> "FILLED"
	case "closed" -> "CLOSED"
	case "open" -> "OPEN"
	case "frozen" -> "FROZEN"
	else -> null
	
}
fun mapWorkerType (parameter) =
parameter match {
	case "Employee" -> "EE"
	case "Affiliate" -> "CW"
	else -> null
	
}
var staffingStatus = vars.eventQueryParams."staffingStatus" splitBy(",") map mapstaffingStatus($)
var workerType = vars.eventQueryParams."workerType" splitBy(",") map mapWorkerType($)
var table = if(vars.eventQueryParams.source == "change") p("azure.config.366.tableDelta") else p("azure.config.366.table")
var baseQuery = "select positionId,
 costCenterName,
 costCenterID,
 region,
 regionName,
 regionId,
 jobProfileName,
 supervisoryOrgName,
 typeOfPosition,
 dateTo,
 availableForHire,
 positionStatus,
 locationId,
 supervisoryOrgId,
 dateFrom,
 fte,
 headcount,
 compensationGrade,
 ccogCode,
 lastFunctionallyUpdated,
 effectiveDate,
 jobProfileDescription,
 supOrgManagerName,
 supOrgManagerID,
 jobProfileId,
 dutyStationName,
 dutyStationId,
 primaryIncumbentName,
 primaryIncumbentId,
 workerType,
 workerTypeName,
 workerSubType,
 secondLevelManagerName,
 secondLevelManagerId,
 matrixManagerName,
 matrixManagerId,
 contractTypeID,
 contractTypeName,
 count (1) over () as maxRecords from " ++ table
var whereClause = [("positionStatus IN ('" ++ (staffingStatus joinBy ("','")) ++ "')") if(!isEmpty(staffingStatus)), ("workerType IN ('" ++ (workerType joinBy ("','")) ++ "')") if(!isEmpty(workerType)), ("positionId = :positionId") if (!isEmpty(vars.eventQueryParams.positionId)), ("lastFunctionallyUpdated >= :lastFunctionallyUpdated") if (!isEmpty(vars.eventQueryParams.lastFunctionallyUpdated)), ("effectiveDate >= :effectiveDate") if (!isEmpty(vars.eventQueryParams.effectiveDate))]
var events = ["positionId", "lastFunctionallyUpdated", "effectiveDate"]
var params = vars.eventQueryParams filterObject ((params, notion, knowIn) -> !isBlank(params)) mapObject (costs, level) ->
        ((level): costs) if (events contains level as String) 
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var finalQuery = baseQuery ++ (if(!isEmpty(whereClause)) (" WHERE " ++ (whereClause joinBy (" AND "))) else "") ++ " ORDER BY positionId OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
output application/json
---
    {
        query: finalQuery,
        params: params
    }
