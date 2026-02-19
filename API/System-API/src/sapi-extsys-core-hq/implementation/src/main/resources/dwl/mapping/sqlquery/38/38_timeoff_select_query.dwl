%dw 2.0
/*
* INT 38 - Leave Events
* 20250123 - Aurelia Cadar - Create query for timeoff leave type
* 20250319 - Aurelia Cadar - Added bms automated tests client app
*/
var baseQuery = "select employeeID as staffNumber,
 universalID as personId,
 timeOffStartDate as projectedLeaveStartDate,
 timeOffEndDate as projectedLeaveEndDate,
 timeOffStartDate as actualLeaveStartDate,
 timeOffDate as actualLeaveEndDate,
 units as leaveDuration, 
 timeOffEntryPCT as leavePercentage,
 timeOffTypeName as leaveType,
 timeOffTypeID as leaveTypeId,
 timeOffReasonName as leaveReason,
 timeOffReasonID as leaveReasonId,
 transactionStatus as leaveOrTimeOffRequestStatus,
 createdMoment as creationDate,
 lastFunctionallyUpdated as lastUpdateDate,
 regionName as majorOffice,
 regionID as majorOfficeId,
 supervisoryOrganizationID as supervisoryOrgCode,
 costCenterID as costCenter,
 ftePCT as percentageSalary,
 createdByFullName as createdBy,
 count (1) over () as maxRecords from " ++ p("azure.config.38.timeoffTable")
var majorOfficeFilter = if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.mulesoftTestApp or vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.bmsAutomatedTests) null
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.postmanSoaTest) " regionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.postmanSoaTest ++ "'"
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.sis) " regionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.sis ++ "'"
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.afroSystem) " regionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.afroSystem ++ "'"
	else " regionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.nonExistent ++ "'"
var leaveTypeIdFilter = if(!isEmpty(vars.eventQueryParams.leaveTypeId)) ((vars.eventQueryParams.leaveTypeId splitBy (",") map (("timeOffTypeID = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var majorOfficeIdFilter = if(!isEmpty(vars.eventQueryParams.majorOfficeId)) ((vars.eventQueryParams.majorOfficeId splitBy (",") map (("regionID = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var whereClause = [(" companyID = '" ++ vars.eventQueryParams.organization ++ "'") if(!isEmpty(vars.eventQueryParams.organization)),
	( " timeOffDate <= '" ++ vars.eventQueryParams.endDate ++ "'") if(!isEmpty(vars.eventQueryParams.endDate)),
	( " timeOffStartDate >= '" ++ vars.eventQueryParams.startDate ++ "'") if(!isEmpty(vars.eventQueryParams.startDate)), 
	( " lastFunctionallyUpdated >= '" ++ vars.eventQueryParams.lastUpdated ++ "'") if(!isEmpty(vars.eventQueryParams.lastUpdated)), 
	( " approvalDate >= '" ++ vars.eventQueryParams.approvalDate ++ "'") if(!isEmpty(vars.eventQueryParams.approvalDate)), 
    ("(" ++ leaveTypeIdFilter ++ ")") if(!isEmpty(leaveTypeIdFilter)),
	("(" ++ majorOfficeIdFilter ++ ")") if(!isEmpty(majorOfficeIdFilter)), 
	(majorOfficeFilter) if(!isEmpty(majorOfficeFilter))
]
var pagesize = (vars.eventQueryParams.pageSize default "100") as Number
var page = ((vars.eventQueryParams.page default "1") as Number - 1) * pagesize
var finalQuery = baseQuery ++ (if(!isEmpty(whereClause)) (" WHERE " ++ (whereClause joinBy " AND ")) else "") ++ " ORDER BY employeeID OFFSET " ++ page ++ " rows fetch next " ++ pagesize ++ " rows only"
output application/java
---
{
    query: finalQuery,
    params: {}
}