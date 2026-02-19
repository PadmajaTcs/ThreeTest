%dw 2.0
/*
* INT 328 - Organization Daily
* 20241209 - Aurelia Cadar - Create query for organization daily
* 20241216 - Aurelia Cadar - Changed company filter
* 20250411 - Aurelia Cadar - Added regionId, budgetCenterFlag, effectiveDate and orgSubType filters
* 20250428 - Aurelia Cadar - Added orgName filter
* 20250508 - Aurelia Cadar - Changed orgName from exact match to contains
*/
output application/json
var baseQuery = "select
 defaultOrgCostCenterCode as costCenterCode,
 primaryLocationCountryname as country,
 staffingModel,
 organizationPath as orgPath,
 active as isActive,
 organizationReferenceID as organizationId,
 lastFunctionallyUpdated,
 type as orgType,
 isCountryOffice,
 subtype as orgSubType,
 primaryLocationName as primaryLocation,
 primaryLocationReferenceID as locationId,
 createdMoment,
 organizationCode as shortCode,
 organizationName as orgName,
 defaultOrgCostCenterName as defaultCostCenter,
 availabilityDate as dateFrom,
 inactiveDate as dateTo,
 defaultOrgCostCenterReferenceID as costCenterID,
 regionReferenceID as regionId,
 isCostCenter as budgetCenterFlag,
 regionName as region,
 superiorOrganizationReferenceID as orgIdParent,
 superiorOrganizationName as orgNameParent,
 count (1) over () as maxRecords"
var events = ["region","staffModel","orgPath", "lastFunctionallyUpdated", "regionId", "budgetCenterFlag", "orgSubType", "orgName"]
var params = vars.eventQueryParams filterObject ((params, notion, knowIn) -> !isBlank(params)) mapObject (costs, level) ->
        ((level): costs) if (events contains level as String) 
var table = if(vars.eventQueryParams.source == "change") p("azure.config.365.tableDelta") else p("azure.config.365.table")
fun mapCompany(company) = company match {
		        case "IARC" -> "RC"
		        case "UNAIDS" -> "AI"
		        case "ICC" -> "CC"
		        case "UNITAID" -> "UT"
		        else -> "WHO"
    	}
var companyFilter = if (mapCompany(vars.eventQueryParams.company) == "WHO") " LEFT(organizationCode, 2) != 'RC' AND LEFT(organizationCode, 2) != 'AI' AND LEFT(organizationCode, 2) != 'CC' AND LEFT(organizationCode, 2) != 'UT'"
	else ("LEFT(organizationCode, 2) = '" ++ mapCompany(vars.eventQueryParams.company) ++ "'")
fun whereClause(params) = [("regionName = :region") if (!isEmpty(params.region)), ("organizationName LIKE '%" ++ params.orgName ++ "%'") if (!isEmpty(params.orgName)), ("regionReferenceID = :regionId") if (!isEmpty(params.regionId)) ,("staffingModel LIKE '%" ++ params.staffModel ++ "%'") if (!isEmpty(params.staffModel)), ("organizationPath LIKE '%" ++ params.orgPath ++ "%'") if (!isEmpty(params.orgPath)), (companyFilter) if (!isEmpty(params.company)), ("lastFunctionallyUpdated >= :lastFunctionallyUpdated") if (!isEmpty(params.lastFunctionallyUpdated)), ("isCostCenter = :budgetCenterFlag") if (!isEmpty(params.budgetCenterFlag)), ("subtype LIKE '%" ++ params.orgSubType ++ "%'") if (!isEmpty(params.orgSubType))]
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var finalQuery = baseQuery ++ " from " ++ table ++ (if(!isEmpty(whereClause(vars.eventQueryParams))) " where " else "") ++ (whereClause(vars.eventQueryParams) joinBy(" AND ")) ++ " ORDER BY organizationReferenceID OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"

---
{
        query: finalQuery,
        params: params
}