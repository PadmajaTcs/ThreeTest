%dw 2.0
/*
 * 20250613 - Aurelia Cadar - Create query for Travel Tieback
 */
var travelRequestStatus = if(vars.eventQueryParams.flow == "2") (vars.eventQueryParams.budgetItemTravelRequestStatus splitBy (",")) else null
var flow1Params = {
        budgetItemTravelRequestStatus: vars.eventQueryParams.budgetItemTravelRequestStatus,
        budgetItemLastModifiedDate: vars.eventQueryParams.budgetItemLastModifiedDate
        }
var paramsList = (travelRequestStatus map ((e, i) -> ":param" ++ (i + 1))) joinBy (",")
var flow2Params = (((travelRequestStatus map ((item, index) -> {
	("param" ++ (index + 1)): item
})) reduce ((acc, elem) -> elem ++ acc)) default {}) ++ {
	budgetItemLastModifiedDate: vars.eventQueryParams.budgetItemLastModifiedDate
}
var whereClause = if(vars.eventQueryParams.flow == "1") "budgetItemTravelRequestStatus = :budgetItemTravelRequestStatus and budgetItemLastModifiedDate >= :budgetItemLastModifiedDate and userId IS NOT NULL"
	else "budgetItemTravelRequestStatus not in (" ++ (paramsList default "") ++ ") and least(travelRequestModifiedAfter,expenseReportLastModifiedDate) >= :budgetItemLastModifiedDate"
output application/json
---
{
    query: "SELECT * from " ++ p("azure.config.498.table") ++ " WHERE " ++ whereClause,
    params: if(vars.eventQueryParams.flow == "1") flow1Params else flow2Params
}