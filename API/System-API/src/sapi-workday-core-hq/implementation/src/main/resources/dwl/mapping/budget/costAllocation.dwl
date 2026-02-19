%dw 2.0
output application/xml
/*
* Transform the Workday Request
* 2024-05-21 + Srinu Kayakokula + Mapping the Workday Cost Allocation Request
*/
ns env http://schemas.xmlsoap.org/soap/envelope/
---
env#Envelope @("xmlns:xsd": "http://www.w3.org/2001/XMLSchema"): {
 "env:Header":{
   "wsse:Security" @("env:mustUnderstand": 1 , "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"):{
       "wsse:UsernameToken":{
           "wsse:Username": Mule::p('workday.financialBudget.costAllocation.username'),
           "wsse:Password": Mule::p('secure::workday.financialBudget.costAllocation.password')
       }
   }
},
 "env:Body": {
  "wd:Assign_Costing_Allocation_Request" @("xmlns:wd":"urn:com.workday/bsvc", "wd:version":"v41.2"):{
      "wd:Business_Process_Parameters":{
         "wd:Auto_Complete": true,
         "wd:Run_Now": true
      },
      "wd:Costing_Allocation_Data": {
          "wd:Position_Reference": {
              "wd:ID" @("wd:type": "Position_ID"): vars.data.'SPM_PlanningElementName__c'[0]
          },
          "wd:Position_Element_Effective_As-of_Date": vars.data.'SPM_FundingStartDate__c'[0],
          "wd:Replace_Existing_Costing_Allocation_Intervals": true,
          "wd:Costing_Allocation_Interval_Data": {
              "wd:Start_Date": vars.data.'SPM_FundingStartDate__c'[0],
              "wd:End_Date": vars.data.'SPM_FundingEndDate__c'[0],
              "wd:Costing_Override_ID": vars.data.Name[0],
              "wd:Costing_Allocation_Detail_Data": {
              "wd:Order": 1,
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Custom_Organization_Reference_ID"): vars.data.SPM_PlanningElementName__c[0]
              },
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Grant_ID"): vars.data.SPM_Award__r.CEM_AwardNumber__c
              },
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Project_ID"): vars.data.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c
              },
              "wd:Default_from_Organization_Assignment": true,
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Custom_Organization_Reference_ID"): vars.data.SPM_PlannedCost__r.SPM_ResultOutput__c
              },
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Fund_ID"): vars.data.SPM_Award__r.CEM_Fund__r.CEM_FundCategory__c
              },
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Organization_Reference_ID"): vars.data.SPM_PlannedCost__r.SPM_OrgUnit__r.SPM_CostCenter_External_ID__c
              },
              "wd:Distribution_Percent": vars.data.SPMFundingPercentage__c,
              "wd:Costing_Override_Worktag_Reference":{
                  "wd:ID" @("wd:type": "Region_Reference_ID"): vars.data.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_OrgPath__c
              }
             }
          } 
      }
  }
}
}