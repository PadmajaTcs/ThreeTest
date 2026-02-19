%dw 2.0
/*
* 20241004 - Marius Paraschiv + Update field position id in conformity
* 20241008 - Marius Paraschiv + Update mapping for role assigner 
*/
output application/xml
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
---
env#Envelope @("xmlns:wd":wd, "xmlns:xsd":xsd): {
    env#Header:{
        wsse#Security @("env:mustUnderstand":"1"): {
                "wsse:UsernameToken": {
                    "wsse:Username": "",
                    "wsse:Password": ""
                }
        }
    },
    env#Body:{
        wd#Assign_Roles_Request @("wd:version": "v40.2"):{
            wd#Business_Process_Parameters:{
                wd#Auto_Complete: 1,
                },
                wd#Assign_Roles_Event_Data: {
                    wd#Effective_Date: if (!isBlank(newPayload.SPM_WorkforcePlanNumber__c)) newPayload.SPM_ProgrammeBudgetCycle__r.SPM_TimePeriodStartDate__c else newPayload.SPM_ManagerStartDate__c,
                    wd#Event_Target_Assignee_Reference: {
                        wd#ID @("wd:type": "Position_ID") : vars.positionName[0].Name,
                    },
                    wd#Assign_Roles_Role_Assignment_Data:{
                        wd#Role_Assigner_Reference:{
                            wd#ID @("wd:type": "Project_ID") : if(!isBlank(newPayload.SPM_WorkplanProjectNumber__c)) 
                                newPayload.SPM_WorkplanProjectNumber__c 
                            else if (!isBlank(newPayload.SPM_Workplan__r.SPM_WorkplanProjectNumber__c))
                                newPayload.SPM_Workplan__r.SPM_WorkplanProjectNumber__c
                            else newPayload.SPM_WorkforcePlanNumber__c default ""
                        },
                        wd#Assignable_Role_Reference:{
                            wd#ID @("wd:type": "Organization_Role_ID") : if(payload.data.payload.SPM_ObjectName__c == "SPM_WorkplanFinancialApprover__c") "Project_Approver_" ++ newPayload.SPM_RoleApprovalLevel__c default "1" else "Project_Manager" 
                        },
                        wd#Assignees_to_Add_Reference:{
                            wd#ID @("wd:type": "Position_ID") : vars.positionName[0].Name
                        }
                    }
                }
        	}
    	}
    }