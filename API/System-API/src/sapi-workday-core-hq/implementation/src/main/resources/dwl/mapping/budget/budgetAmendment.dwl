%dw 2.0
output application/xml
/*
* Transform the Workday Request
* 2024-05-21 + Srinu Kayakokula + Mapping the Workday Budget Amendment Request
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
fun fiscalPosting(month) = month match {
    case "01" -> "YE_Dec_P01_Jan"
    case "02" -> "YE_Dec_P02_Feb"
    case "03" ->  "YE_Dec_P03_Mar"
    case "04" -> "YE_Dec_P04_Apr"
    case "05" -> "YE_Dec_P05_May"
    case "06" -> "YE_Dec_P06_Jun"
    case "07" -> "YE_Dec_P07_Jul"
    case "08" -> "YE_Dec_P08_Aug"
    case "09" -> "YE_Dec_P09_Sep"
    case "10" -> "YE_Dec_P10_Oct"
    case "11" -> "YE_Dec_P11_Nov"
    case "12" -> "YE_Dec_P12_Dec"
}
---
env#Envelope @("xmlns:bsvc": "urn:com.workday/bsvc"): {
    "env:Header": {
        "bsvc:Workday_Common_Header":{
           "bsvc:Include_Reference_Descriptors_In_Response": "1"
        },
        "wsse:Security" @("env:mustUnderstand":"1","xmlns:wsse": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
           "wsse:UsernameToken": {
               "wsse:Username": Mule::p('workday.financialBudget.budgetPlan.username'),
               "wsse:Password": Mule::p('secure::workday.financialBudget.budgetPlan.password')
           }
       }
    },
    "env:Body": {
        "bsvc:Import_Budget_Amendment_Request" @("bsvc:version": "v40.2"):  {
            "bsvc:Business_Process_Parameters": {
                "bsvc:Auto_Complete": "1"
            
           } ,
        "bsvc:Budget_Amendment_High_Volume_Data": {
            "bsvc:Company_Or_Company_Hierarchy_Reference": {
                "bsvc:ID" @("bsvc:type": "Company_Reference_ID"): Mule::p(("financialBudget.companyReference." ++ payload.'SPM_PlannedCost__r'.'SPM_PlanningElement__r'.'ampi__Implementation_Plan__r'.'SPM_OwningOrgUnit__r'.'SPM_Entity__c'[0]))
            },
            "bsvc:Budget_Structure_Reference": {
                "bsvc:ID" @("bsvc:type": "Budget_Structure_ID"): "WHO_FIN_PLAN_DURATION"
            },
            "bsvc:Budget_Name_Reference": {
                 "bsvc:ID" @("bsvc:type": "Custom_Budget_ID"): payload.'SPM_BudgetCycle__c'[0]
            },
            "bsvc:Fiscal_Year": payload.'SPM_BudgetCycle__c'[0],
            "bsvc:Amendment_Date": payload.LastModifiedDate[0],
            "bsvc:Description": "",
            "bsvc:Budget_Amendment_Type_Reference": {
                 "bsvc:ID" @("bsvc:type": "Business_Plan_Amendment_Type_ID"): "AMENDMENTS"
            },
            "bsvc:Amendment_Entry_Data": {
                "bsvc:Fiscal_Time_Interval_Reference":{
                    "bsvc:ID" @("bsvc:type": "Fiscal_Posting_Interval_ID"): fiscalPosting((payload.LastModifiedDate[0])[5 to 6]) 
                },
                "bsvc:Accounting_Worktag_Reference":{
                    "bsvc:ID" @("bsvc:type": "Organization_Reference_ID"): payload.'SPM_PlanningElementName__c'[0]
                },
                "bsvc:Accounting_Worktag_Reference":{
                    "bsvc:ID" @("bsvc:type": "Grant_ID"): payload.'SPM_Award__r'.'CEM_AwardNumber__c'[0]
                },
                "bsvc:Accounting_Worktag_Reference":{
                    "bsvc:ID" @("bsvc:type": "Project_ID"): payload.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c[0]
                },
                "bsvc:Budget_Currency_Reference":{
                   "bsvc:ID" @("bsvc:type": "Currency_ID"): payload.'CurrencyIsoCode'[0]
                },
                "bsvc:Budget_Debit_Amount": payload.'SPM_FundingAmount__c'[0]
            }
        }
    }
}
}