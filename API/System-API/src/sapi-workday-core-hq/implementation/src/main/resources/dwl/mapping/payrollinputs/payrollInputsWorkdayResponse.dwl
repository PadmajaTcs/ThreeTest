%dw 2.0
/*
 * 20240903 - Aurelia - mapping update
 */
var data = Mule::p('workday.payrollinputs.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
output application/json skipNullOn="everywhere"
---
{
	"records": sizeOf(payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Data.*Payroll_Input),
	"tenant": (result default[])[0],
	"duration": ( (vars.calculateduration_endTime default defaultdate) - (vars.calculateduration_startTime default defaultdate)),
    "ResponseResults": {
        "TotalResults": payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Results.Total_Results,
        "TotalPages": payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Results.Total_Pages,
        "PageResults": payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Results.Page_Results,
        "Page": payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Results.Page
    },
    "ResponseData": {
        "PayrollInput": payload.Envelope.Body.Get_Submit_Payroll_Inputs_Response.Response_Data.*Payroll_Input map {
            "PayrollInputID": $.Payroll_Input_Reference.*ID[?($.@"type" == "Payroll_Input_ID")][0],
            "BatchID": $.Payroll_Input_Data.Batch_ID,
            "OngoingInput": if($.Payroll_Input_Data.Ongoing_Input == "1") true else false,
            "StartDate": $.Payroll_Input_Data.Start_Date,
            "EndDate": $.Payroll_Input_Data.End_Date,
            "CompanyReferenceID": $.Payroll_Input_Data.Company_Reference.*ID[?($.@"type" == "Company_Reference_ID")][0],
            "EmployeeID": $.Payroll_Input_Data.Worker_Reference.*ID[?($.@"type" == "Employee_ID")][0],
            "DeductionCode": $.Payroll_Input_Data.Deduction_Reference.*ID[?($.@"type" == "Deduction_Code")][0],
            "EarningCode": $.Payroll_Input_Data.Earning_Reference.*ID[?($.@"type" == "Earning_Code")][0],
            "Adjustment": $.Payroll_Input_Data.Adjustment,
            "CurrencyID": $.Payroll_Input_Data.Currency_Reference.*ID[?($.@"type" == "Currency_ID")][0],
            "Amount": $.Payroll_Input_Data.Amount,
            "PayrollReason": $.Payroll_Input_Data.Worktag_Data.Custom_Worktag_08_Reference.*ID[?($.@"type" == "Custom_Worktag_08_ID")][0],
            "LoanNumber": $.Payroll_Input_Data.Worktag_Data.Custom_Worktag_02_Reference.*ID[?($.@"type" == "Custom_Worktag_2_ID")][0],
            "ProjectID": $.Payroll_Input_Data.Project_ID,
            "OrganizationReferenceID": $.Payroll_Input_Data.Workplan_Task_ID,
            "GrantID": $.Payroll_Input_Data.Grant_ID,
            "AdditionalInputDetailsData": $.Payroll_Input_Data.*Additional_Input_Details_Data map (item) -> {
                "WorkdayRelatedCalculation_ID": item.Related_Calculation_Reference.*ID[?($.@"type" == "Related_Calculation_ID")][0],
                 "InputValue": item.Input_Value
            }
        }
}
}