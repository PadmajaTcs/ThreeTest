%dw 2.0
output application/xml
/*
* Create pia-recurring workday body
* 2024-03-15 + Srinu K + Create workday Body
* 20240523 - Jerome Carton - now we can manage multiple lines in Additional_Input_Details_Data
* I was trying to use  skipNullOn="everywhere" to hide Additional_Input_Details_Data when Related_Calculation_Reference_Type is not defined but it was not working.
* So I had to do that test: if (sizeOf(item.lines filter ($.Related_Calculation_Reference_Type == "")) != sizeOf(item.lines))
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
ns wd urn:com.workday/bsvc
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var username = Mule::p('workday.genericDeductions.username')
var password = Mule::p('secure::workday.genericDeductions.password')
---
env#Envelope @("xmlns:xsd": "http://www.w3.org/2001/XMLSchema"): {
    "env:Header": {
       wsse#Security @("env:mustUnderstand":"1"): {
           "wsse:UsernameToken": {
               "wsse:Username": username,
               "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): password
           }
       }
   },
     env#Body: {
        wd#Submit_Payroll_Input_Request @("wd:version": "v40.2"):{
"wd:Payroll_Input_Data": payload map (item) ->

{
               "wd:Payroll_Input_ID": item.lines[0].'Payroll_Input_ID',
               "wd:Batch_ID": item.lines[0]."Batch_ID",
               "wd:Ongoing_Input": item.lines[0]."Ongoing_Input" == "Y",
               "wd:Start_Date": item.lines[0]."Start_Date",
               "wd:End_Date": item.lines[0]."End_Date",
                "wd:Company_Reference":{
                    "wd:ID" @("wd:type":"Company_Reference_ID"): item.lines[0].Company_Reference_ID default "CO-WHO"
                },
               "wd:Worker_Reference": {
                  "wd:ID" @("wd:type":"Employee_ID"): item.lines[0]."Employee_ID",
                },
                ("wd:Deduction_Reference": {
                  "wd:ID" @("wd:type":"Deduction_Code"): item.lines[0]."Deduction_Code"
                }) if !isEmpty(item.lines[0].'Deduction_Code'),
                ("wd:Earning_Reference": {
                  "wd:ID" @("wd:type":"Earning_Code"): item.lines[0]."Earning_Code"
                }) if !isEmpty(item.lines[0].'Earning_Code'),
                ("wd:Currency_Reference":{
                  "wd:ID" @("wd:type":"Currency_ID"): item.lines[0].Currency_ID
                }) if !isEmpty(item.lines[0].'Currency_ID'),
                ("wd:Amount": item.lines[0].Amount) if !isEmpty(item.lines[0].Amount),
                "wd:Comment": item.lines[0].Comment default "",
                "wd:Worktag_Data":{
                    ("wd:Custom_Worktag_08_Reference":{
                       "wd:ID" @("wd:type": "Custom_Worktag_08_ID"): item.lines[0].'Payroll_Reason'
                    }) if !isEmpty(item.lines[0].'Payroll_Reason'),
                    ("wd:Custom_Worktag_02_Reference":{
                       "wd:ID" @("wd:type": "Custom_Worktag_2_ID"): item.lines[0].'Loan_Number'
                    })if !isEmpty(item.lines[0].'Loan_Number') ,


("wd:Project_Reference":{
                       "wd:ID" @("wd:type":"Project_ID"): item.lines[0]."Project_ID"
                    })if !isEmpty(item.lines[0].'Project_ID') ,



                    ("wd:Custom_Organization_Reference":{
                       "wd:ID" @("wd:type":"Organization_Reference_ID"): item.lines[0]."Workplan_Task_ID"
                    })if !isEmpty(item.lines[0].'Workplan_Task_ID') ,
                    ("wd:Grant_Reference":{
                      "wd:ID" @("wd:type": "Grant_ID"): item.lines[0].Grant_ID
                   }) if !isEmpty(item.lines[0].'Grant_ID')
                },
    ("wd:Additional_Input_Details_Data": item.lines map (line) ->
    {
                
                    ("wd:Related_Calculation_Reference":
                    {
                      "wd:ID" @("wd:type":line.Related_Calculation_Reference_Type): line."Related_Calculation_ID"
                    }) if (line."Related_Calculation_ID" != ""),
                    ("wd:Input_Value": line."Input_Value") if (line."Related_Calculation_ID" != "")
    }) if (sizeOf(item.lines filter ($.Related_Calculation_Reference_Type == "")) != sizeOf(item.lines)),
    "wd:Adjustment": item.lines[0].Adjustment == "Y"
},
        }
}}