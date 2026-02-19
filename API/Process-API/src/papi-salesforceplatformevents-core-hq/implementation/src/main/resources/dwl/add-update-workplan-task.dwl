%dw 2.0
output application/xml
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
var fSource = (flatten(vars.fundingSource)) reduce ($+$) default ""
---
env#Envelope @("xmlns:wd":wd): {
    env#Header:{
        wsse#Security @("env:mustUnderstand":"1"): {
                "wsse:UsernameToken": {
                    "wsse:Username": "",
                    "wsse:Password": ""
                }
        }
    },
	env#Body: if(!isBlank(newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c)) {
        wd#Organization_Add_Update @("wd:version": "v40.2"):{
            wd#Organization_Data:{
                wd#Organization_Reference_ID: if (lower(newPayload.RecordType.Name) == "position") ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ newPayload.Name) else ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c), // "WT_AFAGO2220432_1.1_Copy_MG",
                wd#Organization_Name: newPayload.name,//"Copy of POB131-CapBuilg"
                wd#Availability_Date: if(isBlank(newPayload.ampi__Actual_Start_Date__c)) newPayload.ampi__Planned_Start_Date__c else newPayload.ampi__Actual_Start_Date__c,
                wd#Include_Organization_Code_In_Name: 1,
                wd#Organization_Code: newPayload.SPM_TaskNumber__c default "1.1_copy",
                wd#Organization_Type_Reference: {
                    wd#Organization_Type_Name: "Workplan Task" //fixed value, according to mapping
                },
                wd#Organization_Subtype_Reference:{
                    wd#Organization_Subtype_Name: "Workplan Task"
                },
                wd#Organization_Visibility_Reference: {
                    wd#Organization_Visibility_Name: "Everyone" //no mapping provided
                },
                wd#Container_Organization_Reference:{
                    wd#ID @("wd:type": "Organization_Reference_ID"): lower(newPayload.RecordType.Name) match {
    case "product/service" -> "WTH_ALL_WORKPLAN_TASKS"
    case "activity" -> "WTH_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c
    case "task" -> "WTH_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c
    case "position" -> "WTH_ALL_WORKPLAN_TASKS"
    else -> ""//"WTH_AFAGO2220432_1"
}
                }
            }
        }        	
    } else {
        wd#Organization_Add_Update @("wd:version": "v40.2"):{
            wd#Organization_Data:{
                wd#Organization_Reference_ID: fSource.SPM_Funding_Source_Number__c, // "WT_AFAGO2220432_1.1_Copy_MG",
                wd#Organization_Name: newPayload.name, // "Copy of POB131-CapBuilg"
                wd#Availability_Date: fSource.SPM_FundingStartDate__c,//"2021-12-15T00:00:00.000-08:00",or newPayload.ampi__Actual_Start_Date__c,
                wd#Include_Organization_Code_In_Name: 1,
                wd#Organization_Code: "1.1_copy",//"1_copy", //no mapping provided
                wd#Organization_Type_Reference: {
                    wd#Organization_Type_Name: "Workplan Task" //fixed value, according to mapping
                },
                wd#Organization_Subtype_Reference:{
                    wd#Organization_Subtype_Name: "Workplan Task"
                },
                wd#Organization_Visibility_Reference: {
                    wd#Organization_Visibility_Name: "Everyone" //no mapping provided
                },
                wd#Container_Organization_Reference:{
                    wd#ID @("wd:type": "Organization_Reference_ID"): lower(newPayload.RecordType.Name) match {
    case "product/service" -> "WTH_ALL_WORKPLAN_TASKS"
    case "activity" -> "WTH_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c
    case "task" -> "WTH_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c
    case "position" -> "WTH_ALL_WORKPLAN_TASKS"
    else -> ""
}//"WTH_AFAGO2220432_1"
                }
            }
        }        	
    }
}