%dw 2.0
output application/json
ns wd urn:com.workday.report/CR_INT38_Generic_Workday_Leave_Event_Outbound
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
		"staffNumber": $.Leave_of_Absence_Requests_group.Staff_Number,
		"personId": $.Leave_of_Absence_Requests_group.Person_ID,
	  	"leave": {
		"projectedLeaveStartDate": $.Leave_of_Absence_Requests_group.Projected_Leave_Start_Date,
		"projectedLeaveEndDate": $.Leave_of_Absence_Requests_group.Projected_Leave_End_Date,
		"actualLeaveStartDate": $.Leave_of_Absence_Requests_group.Actual_Leave_Start_Date,
		"actualLeaveEndDate": $.Leave_of_Absence_Requests_group.Actual_Leave_End_Date,
		"leaveDuration":  $.Leave_of_Absence_Requests_group.Leave_Duration,
		"leavePercentage":  $.Leave_of_Absence_Requests_group.Leave_Percentage,
		"leavePlan": $.Leave_of_Absence_Requests_group.Leave_Plan,
		"leaveType": $.Leave_of_Absence_Requests_group.Leave_Type.@Descriptor,
		"leaveTypeId": $.Leave_of_Absence_Requests_group.Leave_Type_ID,
		"leaveTypeIncludingFamily": $.Leave_of_Absence_Requests_group.Leave_Type_Including_Family.@Descriptor,
		"leaveReason": $.Leave_of_Absence_Requests_group.Leave_Reason.@Descriptor,
		"leaveReasonId": $.Leave_of_Absence_Requests_group.Leave_Reason_ID,
		"percentagePartialPay": $.Leave_of_Absence_Requests_group.Percentage_Partial_Pay,
		"canceledOrDeletedFlag": $.Leave_of_Absence_Requests_group.Leave_or_Time_Off_Request_Status.@Descriptor,
		"creationDate": $.Leave_of_Absence_Requests_group.Creation_Date,
		"lastUpdateDate": $.Leave_of_Absence_Requests_group.Last_Update_Date,
		"absenceAttendanceId":  $.Leave_of_Absence_Requests_group.Absence_Attendance_ID,
		"majorOffice":  $.Leave_of_Absence_Requests_group.Major_Office,
		"orgId": $.Leave_of_Absence_Requests_group.Org_ID,
		"costCenter": $.Leave_of_Absence_Requests_group.Cost_Center_ID,
		"percentageSalary": $.Leave_of_Absence_Requests_group.Percentage_Salary,
		"createdBy": $.Leave_of_Absence_Requests_group.Created_by.@Descriptor
	  	}
	}
