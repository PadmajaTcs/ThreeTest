%dw 2.0
output application/xml
/*
* Transform the Workday Request
* 2024-05-21 + Srinu Kayakokula + Mapping the Workday Budget Request
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
---
env#Envelope @("xmlns:bsvc": "urn:com.workday/bsvc"): {
    "env:Header": {
        "wsse:Security" @("env:mustUnderstand":"1","xmlns:wsse": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
           "wsse:UsernameToken": {
               "wsse:Username": Mule::p('workday.financialBudget.budgetPlan.username'),
               "wsse:Password": Mule::p('secure::workday.financialBudget.budgetPlan.password')
           }
       }
    },
    "env:Header": "bsvc:Workday_Common_Header": {
        "bsvc:Include_Reference_Descriptors_In_Response": "1"
    },
    "env:Body": {
        "bsvc:Import_Budget_High_Volume_Request" @("bsvc:version": "v40.2"): {
            "bsvc:Import_Mode_Reference":{
                "bsvc:ID" @("bsvc:type":"Budget_Import_Mode_ID"): "INCREMENTAL_ADD_NO_UPDATE"
            },
            "bsvc:Business_Process_Parameters": {
                "bsvc:Auto_Complete": "1"
            },
            "bsvc:Budget_Data": {
                "bsvc:Submit": "1",
                "bsvc:Budget_Structure_Reference": {
                    "bsvc:ID" @("bsvc:type": "Budget_Structure_ID"): "WHO_FIN_PLAN_DURATION"
                },
                "bsvc:Budget_Name_Reference": {
                    "bsvc:ID" @("bsvc:type": "Custom_Budget_ID"): payload.'SPM_BudgetCycle__c'[0]
                },
                "bsvc:Budget_Period_Reference": {
                    "bsvc:ID" @("bsvc:type": "WID"): payload.'SPM_BudgetCycle__c'[0]
                },
                "bsvc:Budget_Lines_Data": {
                    "bsvc:Company_Reference": {
                         "bsvc:ID" @("bsvc:type": "Company_Reference_ID"): Mule::p(("financialBudget.companyReference." ++ payload.'SPM_PlannedCost__r'.'SPM_PlanningElement__r'.'ampi__Implementation_Plan__r'.'SPM_OwningOrgUnit__r'.'SPM_Entity__c'[0]))
                    },
                    "bsvc:Budget_Currency_Reference": {
                        "bsvc:ID" @("bsvc:type": "Currency_ID"): payload.'CurrencyIsoCode'[0]
                    },
                    "bsvc:Budget_Debit_Amount": payload.'SPM_FundingAmount__c'[0],
                    "bsvc:Accounting_Worktag_Reference": {
                        "bsvc:ID" @("bsvc:type": "Organization_Reference_ID"): payload.'SPM_PlanningElementName__c'[0]
                    },
                     "bsvc:Accounting_Worktag_Reference": {
                        "bsvc:ID" @("bsvc:type": "Grant_ID"): payload.'SPM_Award__r'.'CEM_AwardNumber__c'[0]
                    },
                     "bsvc:Accounting_Worktag_Reference": {
                        "bsvc:ID" @("bsvc:type": "Project_ID"): payload.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c[0]
                    }
                }
            }
        }
    }
}