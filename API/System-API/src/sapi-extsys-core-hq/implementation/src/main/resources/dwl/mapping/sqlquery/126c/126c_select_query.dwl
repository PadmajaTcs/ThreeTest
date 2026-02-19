%dw 2.0
/*
 * 20241028 - jerome carton - updates on existing code with role-based filtering
 * 20241118 - Leonardo Fernandes - updated the dynamic filtering logic
 * Modified the query conditions to use 'LIKE' with wildcards ('%') instead of '=' for partial matching.
 * This update ensures role-based filtering supports "contains" functionality, enhancing query flexibility.
 * 20241129 - Leonardo Fernandes - fix bug total records fixed
 * 20241209 - Marius Paraschiv + Update function with correlation identifier
 * 20250205 - Aurelia Cadar - updated list of filters and added exact match for personId and staffNetworkId
 * 20250331 - Aurelia Cadar - added effectiveDate filter
 * 20250521 - Aurelia Cadar - added wpro worker type in the applicable filters
 */
output application/json
var emailAddress = vars.eventQueryParams.emailAddress
var lastName = vars.eventQueryParams.lastName
var firstName = vars.eventQueryParams.firstName
var fullName = vars.eventQueryParams.fullName
var personId = vars.eventQueryParams.personId
var userPersonType = vars.eventQueryParams.personType
var departmentCode = vars.eventQueryParams.departmentCode
var jobProfileCompGrade = vars.eventQueryParams.jobProfileCompGrade
var staffNetworkId = vars.eventQueryParams.staffNetworkId
var employeeNumber = vars.eventQueryParams.employeeNumber
var majorOfficeId = vars.eventQueryParams.majorOfficeId
var procurementAccess = vars.eventQueryParams.procurementAccess
var lastUpdateDate = vars.eventQueryParams.lastUpdateDate 
var effectiveDate = vars.eventQueryParams.effectiveDate 
var departmentName = vars.eventQueryParams.departmentName 
var costCenterCode = vars.eventQueryParams.costCenterCode 
var workerCompGrade = vars.eventQueryParams.workerCompGrade 
var equalOrSinceFlag = vars.eventQueryParams.equalOrSinceFlag

var page = ((vars.eventQueryParams.page default "1") as Number) - 1 // Page starts at 1 in API, subtracting 1 for 0-based indexing
var pageSize = (vars.eventQueryParams.pageSize default "100") as Number // Default page size is 100
var workerType = upper(vars.eventQueryParams.workerType)
var workerData = upper(vars.eventQueryParams.workerData)

// Determine the view based on workerData and workerType
var view = do {
    if (workerData == "FULLDATA")
        if (workerType == "WORKERS")
            "vwINT126_MS_Full_WorkerDetailsWithPrimaryData"
        else if (workerType == "WORKERDETAILS")
            "vwINT126_MS_Full_WorkerDetailsWithPrimaryData"
        else if (workerType == "ADDRESSES")
            "vwINT126_MS_Full_Addresses"
        else if (workerType == "CONTRACTS")
            "vwINT126_MS_Full_Contracts"
        else if (workerType == "POSITIONS")
            "vwINT126_MS_Full_Positions"
        else if (workerType == "DEPENDENTS")
            "vwINT126_MS_Full_Dependents"
        else if (workerType == "PHONES")
            "vwINT126_MS_Full_Phones"
        else
            "vwINT126_MS_Full_WorkerDetailsWithPrimaryData"
    else
        if (workerType == "WORKERS")
            "vwINT126_MS_Updated_WorkerDetailsWithPrimaryData"
        else if (workerType == "WORKERDETAILS")
            "vwINT126_MS_Updated_WorkerDetailsWithPrimaryData"
        else if (workerType == "ADDRESSES")
            "vwINT126_MS_Updated_Addresses"
        else if (workerType == "CONTRACTS")
            "vwINT126_MS_Updated_Contracts"
        else if (workerType == "POSITIONS")
            "vwINT126_MS_Updated_Positions"
        else if (workerType == "DEPENDENTS")
            "vwINT126_MS_Updated_Dependents"
        else if (workerType == "PHONES")
            "vwINT126_MS_Updated_Phones"
        else
            "vwINT126_MS_Updated_WorkerDetailsWithPrimaryData"
}

// Define applicable filters based on worker type
var applicableFilters = {
    WORKERS: ["email", "lastName", "firstName", "fullName", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "departmentCode", "majorOfficeId", "departmentName", "costCenterCode"],
    WORKERDETAILS: ["email", "lastName", "firstName", "fullName", "departmentCode", "jobProfileCompGrade", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "majorOfficeId", "workerCompGrade", "departmentName", "costCenterCode"],
    ADDRESSES: ["email", "lastName", "firstName", "fullName", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "majorOfficeId"],
    CONTRACTS: ["email","lastName", "firstName", "fullName", "departmentCode", "jobProfileCompGrade", "employeeNumber", "personId", "personType", "majorOfficeId"],
    POSITIONS: ["email","lastName", "firstName", "fullName", "departmentCode", "jobProfileCompGrade", "majorOfficeId", "employeeNumber", "personId", "personType", "departmentName", "costCenterCode"],
    DEPENDENTS: ["email", "lastName", "firstName", "fullName", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "majorOfficeId"],
    PHONES: ["email", "lastName", "firstName", "fullName", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "majorOfficeId"],
    WPRO: ["email", "lastName", "firstName", "fullName", "departmentCode", "jobProfileCompGrade", "staffNetworkId", "employeeNumber", "procurementAccess", "personId", "personType", "majorOfficeId", "workerCompGrade", "departmentName", "costCenterCode"],
}


// Dynamically build conditions based on non-null parameters and applicable filters for the worker type
var conditions = [
    " (employeeNumber <> '' AND employeeNumber IS NOT NULL) " // Placeholder to facilitate appending additional conditions
] ++ (
    if (applicableFilters[workerType] != null) 
        applicableFilters[workerType] map ((filter) ->
            if ((vars.eventQueryParams[filter] default null) != null and filter == "personType")
                "[userPersonType] LIKE '%' || :userPersonType || '%'"
            else if ((vars.eventQueryParams[filter] default null) != null)
                (if (filter == "personId" or filter == "staffNetworkId") (filter ++ " = :" ++ filter) else ("[" ++ filter ++ "] LIKE '%' || :" ++ filter ++ " || '%'"))
            else
                null
        )
    else []
) filter ((condition) -> condition != null)


var whereClauseUpdated = if (sizeOf(conditions) > 0) " AND " ++ (conditions joinBy " AND ") else ""

var baseQueryFull = "with
e as (
    SELECT DISTINCT
    employeeNumber
    FROM INT126." ++ view ++ " 
    WHERE  (employeeNumber <> '' AND employeeNumber IS NOT NULL)  " ++ whereClauseUpdated ++ " ORDER BY employeeNumber OFFSET :page * :pageSize rows fetch next :pageSize rows only
    )
select 
    RECORDS = count(*) over ()
	,TOTAL_EMPLOYEES = (select count(distinct employeeNumber) from e)
    ,TOTAL_EMPLOYEES_NOFILTER = (select count(distinct employeeNumber) from INT126." ++ view ++ " )
    ,TOTAL_EMPLOYEES_WITHFILTER = (SELECT count(distinct employeeNumber) FROM INT126.vwINT126_MS_Full_WorkerDetailsWithPrimaryData 
    WHERE  (employeeNumber <> '' AND employeeNumber IS NOT NULL)   " ++ whereClauseUpdated ++ ") 
	,d.*,correlationId = '" ++ correlationId ++ "'
    from e
    inner join INT126." ++ view ++ " as d on d.employeeNumber = e.employeeNumber"   
    
    
var baseQueryUpdated = "select RECORDS = (select count(1) from INT126." ++ view ++ ")
						,TOTAL_EMPLOYEES = count(1) over ()
						,TOTAL_EMPLOYEES_NOFILTER = (select count(distinct employeeNumber) from INT126." ++ view ++ " )
						,TOTAL_EMPLOYEES_WITHFILTER = (SELECT count(distinct employeeNumber) 
	FROM INT126.vwINT126_MS_Updated_WorkerDetailsWithPrimaryData
	WHERE  (
				(:equalOrSinceFlag = 'equal' and (convert(date,lastUpdateDate) = :lastUpdateDate or :lastUpdateDate is NULL) " ++ (if(!isEmpty(effectiveDate)) "AND (convert(date,effectiveDate) = :effectiveDate OR :effectiveDate IS NULL)" else "") ++ ")
			 or (:equalOrSinceFlag = 'since' and (convert(date,lastUpdateDate) >= :lastUpdateDate or :lastUpdateDate is NULL) " ++ (if(!isEmpty(effectiveDate)) "AND (convert(date,effectiveDate) >= :effectiveDate OR :effectiveDate IS NULL)" else "") ++ ")
		)
	 AND  (employeeNumber <> '' AND employeeNumber IS NOT NULL) " ++ whereClauseUpdated ++ ")
						,v.*,correlationId = '" ++ correlationId ++ "'
FROM INT126."++ view ++ " as v
inner join
(
 
	SELECT employeeNumber,lastUpdateDate
	,Effective_Date_Order = ROW_NUMBER() OVER (PARTITION BY employeeNumber ORDER by lastUpdateDate DESC)
	FROM INT126."++ view ++ "
	WHERE (
				(:equalOrSinceFlag = 'equal' and (convert(date,lastUpdateDate) = :lastUpdateDate or :lastUpdateDate is NULL) " ++ (if(!isEmpty(effectiveDate)) "AND (convert(date,effectiveDate) = :effectiveDate OR :effectiveDate IS NULL)" else "") ++ ")
			 or (:equalOrSinceFlag = 'since' and (convert(date,lastUpdateDate) >= :lastUpdateDate or :lastUpdateDate is NULL) " ++ (if(!isEmpty(effectiveDate)) "AND (convert(date,effectiveDate) >= :effectiveDate OR :effectiveDate IS NULL)" else "") ++ ")
		)
	AND (employeeNumber <> '' AND employeeNumber IS NOT NULL) " ++ whereClauseUpdated ++ "
	ORDER BY employeeNumber OFFSET :page * :pageSize  rows fetch next :pageSize rows only
 
) as r on r.employeeNumber = v.employeeNumber and convert(date,r.lastUpdateDate) = convert(date,v.lastUpdateDate)
and r.Effective_Date_Order = 1
order by
employeeNumber
,v.lastUpdateDate;" ++ " "

var baseQueryEffectiveDateUpdated = "select RECORDS = (select count(1) from INT126." ++ view ++ ")
						,TOTAL_EMPLOYEES = count(1) over ()
						,TOTAL_EMPLOYEES_NOFILTER = (select count(distinct employeeNumber) from INT126." ++ view ++ " )
						,TOTAL_EMPLOYEES_WITHFILTER = (SELECT count(distinct employeeNumber) 
	FROM INT126.vwINT126_MS_Updated_WorkerDetailsWithPrimaryData
	WHERE  (
          (:equalOrSinceFlag = 'equal' AND (convert(date,effectiveDate) = :effectiveDate OR :effectiveDate IS NULL))
    OR	(:equalOrSinceFlag = 'since' AND (convert(date,effectiveDate) >= :effectiveDate OR :effectiveDate IS NULL))
          )
	 AND  (employeeNumber <> '' AND employeeNumber IS NOT NULL) " ++ whereClauseUpdated ++ ")
						,v.*,correlationId = '" ++ correlationId ++ "'
FROM INT126."++ view ++ " as v
inner join
(
 
	SELECT employeeNumber,effectiveDate
	,Effective_Date_Order = ROW_NUMBER() OVER (PARTITION BY employeeNumber ORDER by effectiveDate DESC)
	FROM INT126."++ view ++ "
	WHERE (
        (:equalOrSinceFlag = 'equal' AND (convert(date,effectiveDate) = :effectiveDate OR :effectiveDate IS NULL))
    OR	(:equalOrSinceFlag = 'since' AND (convert(date,effectiveDate) >= :effectiveDate OR :effectiveDate IS NULL))
          )
	AND (employeeNumber <> '' AND employeeNumber IS NOT NULL) " ++ whereClauseUpdated ++ "
	ORDER BY employeeNumber OFFSET :page * :pageSize  rows fetch next :pageSize rows only
 
) as r on r.employeeNumber = v.employeeNumber and convert(date,r.effectiveDate) = convert(date,v.effectiveDate)
and r.Effective_Date_Order = 1
order by
employeeNumber
,v.effectiveDate;" ++ " "

// Build the parameters object, excluding null values
var params = {
    (if (emailAddress != null) "email": emailAddress else null),
    (if (lastName != null) "lastName": lastName else null),
    (if (firstName != null) "firstName": firstName else null),
    (if (fullName != null) "fullName": fullName else null),
    (if (personId != null) "personId": personId else null),
    (if (userPersonType != null) "userPersonType": userPersonType else null),
    (if (departmentCode != null) "departmentCode": departmentCode else null),
    (if (jobProfileCompGrade != null) "jobProfileCompGrade": jobProfileCompGrade else null),
    (if (staffNetworkId != null) "staffNetworkId": staffNetworkId else null),
    (if (employeeNumber != null) "employeeNumber": employeeNumber else "employeeNumber": "NULL"),
    (if (majorOfficeId != null) "majorOfficeId": majorOfficeId else null),
    (if (procurementAccess != null) "procurementAccess": procurementAccess else null),
    (if (lastUpdateDate != null) "lastUpdateDate": lastUpdateDate else null),
    (if (effectiveDate != null) "effectiveDate": effectiveDate else null),
    (if (departmentName != null) "departmentName": departmentName else null),
    (if (costCenterCode != null) "costCenterCode": costCenterCode else null),
    (if (workerCompGrade != null) "workerCompGrade": workerCompGrade else null),
    (if (equalOrSinceFlag != null) "equalOrSinceFlag": equalOrSinceFlag else null),
    (if (page != null) "page": page else null),
    (if (pageSize != null) "pageSize": pageSize else null)
} filterObject ((value, key) -> value != null) // Remove null parameters

---
// Return the final query and its parameters
{
  //query: ((if (workerData=="FULLDATA") finalQueryFull else baseQueryUpdated as String) replace /\n/ with " ") replace /\t/ with " " ,
  query: if (workerData=="FULLDATA") baseQueryFull else (if(!isEmpty(lastUpdateDate)) baseQueryUpdated else baseQueryEffectiveDateUpdated)  ,
  params: params
}
