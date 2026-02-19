%dw 2.0
output application/xml
ns wd urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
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
    env#Body:{
        wd#Put_Related_Worktags_for_Worktag_Request @("wd:version": "v40.2"):{
            wd#Related_Worktags_Data @("wd:Replace_All": "1"):{
                wd#Related_Worktag_Reference:{
                     wd#ID @("wd:type": "Organization_Reference_ID"): newPayload.SPM_TaskNumber__c // "TT_AFAGO2220432_1_Copy_MG"
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "PROJECT"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Project_ID"): if(lower(newPayload.RecordType.Name) == "position") newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c else newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c // "PRJ-0000000002"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Project_ID"): if(lower(newPayload.RecordType.Name) == "position") newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c else newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c // "PRJ-0000000002"
                        }
                    }                
                }
            }
        }        	
    }
}