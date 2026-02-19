%dw 2.0
output application/json
ns wd urn:com.workday.report/CR_INT38_Generic_Workday_Time_Off_Event_Outbound
var PREFIX = payload.wd#Report_Data.*wd#Report_Entry
/*
* Transform the XML file to JSON Output
* 2023-06-27 + Dario Diaz + Mapping the payload to JSON Output
* 2024-04-05 Leonardo Fernandes updated to response as Camel case format
* 2024-06-17 Aurelia Cadar updated mapping
*/
---
PREFIX default [] map
    {
		"staffNumber": $.Time_Off_Event_group.Staff_Number,
		"personId": $.Time_Off_Event_group.Person_ID,
	  	"leave": {
		"projectedLeaveStartDate": $.Time_Off_Event_group.Projected_Leave_Start_Date,
		"projectedLeaveEndDate": $.Time_Off_Event_group.Projected_Leave_End_Date,
		"actualLeaveStartDate": $.Time_Off_Event_group.Actual_Leave_Start_Date,
		"actualLeaveEndDate": $.Time_Off_Event_group.Actual_Leave_End_Date,
		"leaveDuration":  $.Time_Off_Event_group.Leave_Duration,
		"leavePercentage":  $.Time_Off_Event_group.Leave_Percentage,
		"leavePlan": $.Time_Off_Event_group.Leave_Plan,
		"leaveType": $.Time_Off_Event_group.Leave_Type.@Descriptor,
		"leaveTypeId": $.Time_Off_Event_group.Leave_Type_ID,
		"leaveTypeIncludingFamily": $.Time_Off_Event_group.Leave_Type_Including_Family.@Descriptor,
		"leaveReason": $.Time_Off_Event_group.Leave_Reason.@Descriptor,
		"leaveReasonId": $.Time_Off_Event_group.Leave_Reason_ID,
		"percentagePartialPay": $.Time_Off_Event_group.Percentage_Partial_Pay,
		"canceledOrDeletedFlag": $.Time_Off_Event_group.Canceled_or_Deleted_Flag.@Descriptor,
		"creationDate": $.Time_Off_Event_group.Creation_Date,
		"lastUpdateDate": $.Time_Off_Event_group.Last_Update_Date,
		"absenceAttendanceId":  $.Time_Off_Event_group.Absence_Attendance_ID,
		"majorOffice":  $.Worker_group.Major_Office,
		"orgId": $.Worker_group.Org_ID,
		"costCenter": $.Worker_group.Cost_Center_ID,
		"percentageSalary": $.Worker_group.percentage_salary,
		"createdBy": $.Time_Off_Event_group.Created_by.@Descriptor
        
	  	}
	}
