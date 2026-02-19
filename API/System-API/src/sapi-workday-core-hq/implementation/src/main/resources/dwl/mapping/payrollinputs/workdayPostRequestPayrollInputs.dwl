%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
var ids = vars.eventQueryParams.piid splitBy (",")
var employeeId = vars.eventQueryParams.employeeId
var deduction = vars.eventQueryParams.deduction
var startDate = vars.eventQueryParams.startDate
var endDate = vars.eventQueryParams.endDate
var earningCode = vars.eventQueryParams.earning
var asOfEffectiveDate = vars.eventQueryParams.asOfEffectiveDate
var asOfEntryDateTime = if(vars.eventQueryParams.page == 1) now() else vars.eventQueryParams.asOfEntryDatetime
var page = vars.eventQueryParams.page
var count = vars.eventQueryParams.count
var openEnded = vars.eventQueryParams.openEnded
---
{
    env#Envelope: {
        env#Header: {
            wsse#Security @("env:mustUnderstand":"1"): {
                "wsse:UsernameToken": {
                    "wsse:Username": p("workday.payrollinputs.username"),
                    "wsse:Password": p("secure::workday.payrollinputs.password")
                }
            }
        },
        env#Body: {
            wd#Get_Submit_Payroll_Inputs_Request  @("wd:version": "v40.2"): {
                (wd#Request_References: {
                    wd#Payroll_Input_Reference @("wd:Descriptor": "string"): ids map {
                        wd#ID @("wd:type": "Payroll_Input_ID"): $
                    }
                }) if (!isEmpty(ids)),
                (wd#Request_Criteria: {
                    (wd#Worker_Reference @("wd:Descriptor": "string"): {
                        wd#ID @("wd:type": "Employee_ID"): employeeId
                    }) if (!isEmpty(employeeId)),
                    (wd#Deduction_Reference @("wd:Descriptor": "string"): {
                        wd#ID @("wd:type": "Deduction_Code"): deduction
                    }) if (!isEmpty(deduction)),
                    (wd#Start_Date: startDate) if (!isEmpty(startDate)),
                    (wd#End_Date: endDate) if (!isEmpty(endDate)),
                    (wd#Earning_Reference @("wd:Descriptor": "string"): {
                        wd#ID @("wd:type": "Earning_Code"): earningCode
                    }) if (!isEmpty(earningCode)),
                    (wd#'Open-Ended_Ongoing_Inputs': openEnded) if (!isEmpty(openEnded))
                }) if (!isEmpty(employeeId) or !isEmpty(deduction) or !isEmpty(startDate) or !isEmpty(endDate) or !isEmpty(earningCode) or !isEmpty(openEnded)),
                (wd#Response_Filter: {
                	(wd#As_Of_Effective_Date: asOfEffectiveDate) if (!isEmpty(asOfEffectiveDate)),
                    (wd#As_Of_Entry_DateTime: asOfEntryDateTime) if (!isEmpty(asOfEntryDateTime)),
                    (wd#Page: page) if (!isEmpty(page)),
                    (wd#Count: count) if (count == true)
                }) if (!isEmpty(asOfEntryDateTime) or !isEmpty(page) or !isEmpty(count) or !isEmpty(asOfEffectiveDate)),
                wd#Response_Group: {
                    wd#Include_Reference: true,
                    wd#Include_Payroll_Input_Data: true
                }
            }
        }
    }
}