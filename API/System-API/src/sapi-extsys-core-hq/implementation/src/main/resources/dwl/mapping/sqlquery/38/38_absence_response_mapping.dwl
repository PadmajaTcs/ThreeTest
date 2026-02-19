%dw 2.0
/*
* INT 38 - Leave events Absence
* 20251222 - Aurelia Cadar + Create response based on generic template
* 20250320 - Alex Stan + return page as number
* 20250324 - Alex Stan + use asOf generic flow
*/
output application/json
fun structRespCostFunds(azureRef, endTime, startTime, structOf) = ( do {
        var coreRef = azureRef map ((resp, inxOf) ->  { 
            staffNumber: resp.staffNumber,
            personId: resp.personId,
            leave: {
            	projectedLeaveStartDate: resp.projectedLeaveStartDate,
            	projectedLeaveEndDate: resp.projectedLeaveEndDate,
            	actualLeaveStartDate: resp.actualLeaveStartDate,
            	actualLeaveEndDate: resp.actualLeaveEndDate,
            	leaveDuration: resp.leaveDuration,
            	leavePercentage: "100%",
            	leavePlan: "Leave of Absence",
            	leaveType: resp.leaveType,
            	leaveTypeId: resp.leaveTypeId,
            	leaveTypeIncludingFamily: resp.leaveTypeIncludingFamily,
            	leaveReason: resp.leaveReason,
            	leaveReasonId: resp.leaveReasonId,
            	percentagePartialPay: resp.percentagePartialPay,
            	leaveOrTimeOffRequestStatus: resp.leaveOrTimeOffRequestStatus,
            	creationDate: resp.creationDate.timestamp,
            	lastUpdateDate: resp.lastUpdateDate.timestamp,
            	absenceAttendanceId: resp.absenceAttendanceId,
            	majorOffice: resp.majorOffice,
            	majorOfficeId: resp.majorOfficeId,
            	supervisoryOrgCode: resp.supervisoryOrgCode,
            	costCenter: resp.costCenter,
            	percentageSalary: resp.percentageSalary,
            	createdBy: resp.createdBy
            }
        }) 
        var defaultdate = now()
    ---
    {
        duration: ((endTime default defaultdate) - (startTime default defaultdate)),
        totalRecords: azureRef..maxRecords[0] default 0,
        page: structOf.page as Number,
        pageSize: sizeOf(coreRef),
        totalPages: if(!isEmpty(azureRef..maxRecords[0])) ceil((azureRef..maxRecords[0]) / structOf.pageSize) else 0,
        asOf: vars.asoftimestampfile,
        data: coreRef
    }}
)
---
structRespCostFunds(payload, vars.calculateduration_endTime, vars.calculateduration_startTime, vars.eventQueryParams)
