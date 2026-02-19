%dw 2.0
/*
* INT 38 - Leave Events
* 20250122 - Aurelia Cadar - Create query for absence leave type
* 20250203 - Aurelia Cadar - Moved properties in global variable, removed majorOffice filter and added multiple values majorOfficeId parameter
* 20250319 - Aurelia Cadar - Added bms automated tests client app
*/
var baseQuery = "select employeeID as staffNumber,
 universalID as personId,
 firstDayOfLeave as projectedLeaveStartDate,
 lastDayOfLeaveEstimated as projectedLeaveEndDate,
 firstDayOfLeave as actualLeaveStartDate,
 lastDayOfLeaveActual as actualLeaveEndDate,
 leaveRequestDurationInDays as leaveDuration,
 leaveTypeExcludingFamilyName as leaveType,
 leaveTypeExcludingFamilyID as leaveTypeId,
 leaveTypeIncludingFamily,
 leaveReasonName as leaveReason,
 leaveReasonID as leaveReasonId,
 percentagePartialPay,
 leaveRequestStatus as leaveOrTimeOffRequestStatus,
 createdMoment as creationDate,
 lastFunctionallyUpdated as lastUpdateDate,
 leaveRequestID as absenceAttendanceId,
 leaveRequestWorkerRegionName as majorOffice,
 leaveRequestWorkerRegionID as majorOfficeId,
 supervisoryOrganizationID as supervisoryOrgCode,
 leaveRequestWorkerCostCenterID as costCenter,
 workerFTE as percentageSalary,
 createdBy,
 count (1) over () as maxRecords from " ++ p("azure.config.38.leaveTable")
var majorOfficeFilter = if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.mulesoftTestApp or vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.bmsAutomatedTests) null
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.postmanSoaTest) " leaveRequestWorkerRegionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.postmanSoaTest ++ "'"
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.sis) " leaveRequestWorkerRegionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.sis ++ "'"
	else if(vars.clientidvalue == vars.globalconfigvariable.ClientApplications.ClientId.afroSystem) " leaveRequestWorkerRegionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.afroSystem ++ "'"
	else " leaveRequestWorkerRegionName = '" ++ vars.globalconfigvariable.ClientApplications.Region.nonExistent ++ "'"
var leaveTypeIdFilter = if(!isEmpty(vars.eventQueryParams.leaveTypeId)) ((vars.eventQueryParams.leaveTypeId splitBy (",") map (("leaveTypeExcludingFamilyID = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var majorOfficeIdFilter = if(!isEmpty(vars.eventQueryParams.majorOfficeId)) ((vars.eventQueryParams.majorOfficeId splitBy (",") map (("leaveRequestWorkerRegionID = '") ++ $ ++ "'")) joinBy (" OR ")) else null
var whereClause = [(" companyID = '" ++ vars.eventQueryParams.organization ++ "'") if(!isEmpty(vars.eventQueryParams.organization)),
	( " lastDayOfLeaveActual <= '" ++ vars.eventQueryParams.endDate ++ "'") if(!isEmpty(vars.eventQueryParams.endDate)),
	( " firstDayOfLeave >= '" ++ vars.eventQueryParams.startDate ++ "'") if(!isEmpty(vars.eventQueryParams.startDate)), 
	( " lastFunctionallyUpdated >= '" ++ vars.eventQueryParams.lastUpdated ++ "'") if(!isEmpty(vars.eventQueryParams.lastUpdated)), 
	( " approvalDate >= '" ++ vars.eventQueryParams.approvalDate ++ "'") if(!isEmpty(vars.eventQueryParams.approvalDate)), 
	(" leaveFamily = '" ++ vars.eventQueryParams.leaveAbsenceFamilyId ++ "'") if(!isEmpty(vars.eventQueryParams.leaveAbsenceFamilyId)), 
	("(" ++ majorOfficeIdFilter ++ ")") if(!isEmpty(majorOfficeIdFilter)), 
	("(" ++ leaveTypeIdFilter ++ ")") if(!isEmpty(leaveTypeIdFilter)), 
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