%dw 2.0
/*
* 20241004 - Marius Paraschiv + Update field position id in conformity
*/
output application/xml
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$)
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
                    wd#Effective_Date: if (!isBlank(newPayload.ampi__Actual_End_Date__c)) newPayload.ampi__Actual_End_Date__c else newPayload.ampi__Planned_End_Date__c,
                    wd#Event_Target_Assignee_Reference: {
                        wd#ID @("wd:type": "Position_ID") : vars.positionName[0].Name
                    },
                    wd#Assign_Roles_Role_Assignment_Data:{
                        wd#Role_Assigner_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID") : if(lower(newPayload.RecordType.Name) == "position") "WT_" ++ newPayload.SPM_WorkforcePlanNumber__c ++ "_" ++ vars.positionName[0].Name else "WT_" ++ newPayload.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.SPM_TaskNumber__c //"WT_AFAGO2220432_1.1_Copy_MG"
                        },
                        wd#Assignable_Role_Reference:{
                            wd#ID @("wd:type": "Organization_Role_ID") : "Task_Responsible_Officer"
                        },
                        wd#Update_Later_Dated_Assignments: 1,
                        wd#Assignees_to_Remove_Reference: {
                            wd#ID @("wd:type": "Position_ID") : vars.positionName[0].Name
                        }
                    }
                }
        	}
    	}
    }