%dw 2.0
output application/xml
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$) default ""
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
    env#Body: {
        wd#Organization_Add_Update @("wd:version": "v40.2"):{
            wd#Organization_Data:{
                wd#Organization_Reference_ID: if (!isBlank(newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c)) ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.SPM_TaskNumber__c ) else ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ newPayload.Name), // "TT_AFAGO2220432_1_Copy_MG",
                wd#Organization_Name: newPayload.Name, // "Copy of POB131-SRDatause", 
                wd#Availability_Date: if(isBlank(newPayload.ampi__Actual_Start_Date__c)) newPayload.ampi__Planned_Start_Date__c else newPayload.ampi__Actual_Start_Date__c,//"2021-12-15T00:00:00.000-08:00"
                wd#Include_Organization_Code_In_Name: 1,
                wd#Organization_Code: newPayload.SPM_TaskNumber__c default "1.1_copy",
                wd#Organization_Type_Reference: {
                    wd#Organization_Type_Name: "Top Task" //fixed value, according to mapping
                },
                wd#Organization_Subtype_Reference:{
                    wd#Organization_Subtype_Name: if ((lower(newPayload.RecordType.Name) == "position") or (lower(newPayload.RecordType.Name) == "product/service")) "Top Task" else "DIRECT_IMPLEMENTATION"//"Top Task"
                },
                wd#Organization_Visibility_Reference: {
                    wd#Organization_Visibility_Name: "Everyone" //no mapping provided
                }
            }
        }        	
    }
}