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
    env#Body: if(!isBlank(newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c)){
        wd#Put_Related_Worktags_for_Worktag_Request @("wd:version": "v40.2"):{
            wd#Related_Worktags_Data @("wd:Replace_All": "1"):{
                wd#Related_Worktag_Reference:{
                     wd#ID @("wd:type": "Organization_Reference_ID"):  if (lower(newPayload.RecordType.Name) == "position") ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ newPayload.Name) else ("WT_" ++ newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c ++ "_" ++ newPayload.SPM_TaskNumber__c) // "WT_AFAGO2220432_1.1_Copy_MG"
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "PROJECT"
                    },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Project_ID"): if(lower(newPayload.RecordType.Name) == "activity") newPayload.ampi__Implementation_Plan__r.SPM_WorkplanProjectNumber__c else newPayload.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c // here, RecordType.Name can have several values, not only activity or workforce, as mentioned in the mapping document//"PRJ-0000000002"
                        }
                    }
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_ORGANIZATION_05"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): if(lower(newPayload.RecordType.Name) == "position") vars.positionName else newPayload.ampi__Project_Objective__r.ampi__Parent_Project_Objective__r.SPM_ResultCode__c // "SP_OUTPUT_2.2.4"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): if(lower(newPayload.RecordType.Name) == "position") vars.positionName else newPayload.ampi__Project_Objective__r.ampi__Parent_Project_Objective__r.SPM_ResultCode__c // "SP_OUTPUT_2.2.4"
                        }
                    }
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_ORGANIZATION_03"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"):  if(lower(newPayload.RecordType.Name) == "product/service") newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c else "" // "TT_AFAGO2220432_1_Copy_MG"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"):  if(lower(newPayload.RecordType.Name) == "product/service") newPayload.ampi__Parent_Activity__r.SPM_TaskNumber__c else "" // "TT_AFAGO2220432_1_Copy_MG"
                        }
                    }
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "REGION"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Region_Reference_ID"): newPayload.SPM_OrgPath__c //"AF"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Region_Reference_ID"): newPayload.SPM_OrgPath__c //"AF"
                        }
                    }
                }
			}
        }        	
    } else {
        wd#Put_Related_Worktags_for_Worktag_Request @("wd:version": "v40.2"):{
            wd#Related_Worktags_Data @("wd:Replace_All": "1"):{
                wd#Related_Worktag_Reference:{
                     wd#ID @("wd:type": "Organization_Reference_ID"):"WT_" ++ fSource.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ fSource.SPM_Funding_Source_Number__c //"WT_AFAGO2220432_1.1_Copy_MG"
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "PROJECT"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Project_ID"): fSource.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c // - here, RecordType.Name can have several values, not only activity or workforce, as mentioned in the mapping document//"PRJ-0000000002"
                        }
                    }                
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_ORGANIZATION_05"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): vars.positionName //"SP_OUTPUT_2.2.4" // fSource.SPM_PlannedCost__r.SPM_ResultOutput__c
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): vars.positionName //"SP_OUTPUT_2.2.4" // fSource.SPM_PlannedCost__r.SPM_ResultOutput__c
                        }
                    }
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_ORGANIZATION_03"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): "WT_" ++ fSource.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ newPayload.name // "TT_AFAGO2220432_1_Copy_MG"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Organization_Reference_ID"): "WT_" ++ fSource.SPM_PlannedCost__r.SPM_PlanningElement__r.ampi__Implementation_Plan__r.SPM_WorkforcePlanNumber__c ++ "_" ++ newPayload.name // "TT_AFAGO2220432_1_Copy_MG"
                        }
                    }
                },
                wd#Related_Worktags_by_Type_Data:{
                    wd#Worktag_Type_Reference: {
                        wd#ID @("wd:type": "Worktag_Type_ID"): "REGION"
                        },
                    wd#Default_Worktag_Data: {
                        wd#Default_Worktag_Reference:{
                            wd#ID @("wd:type": "Region_Reference_ID"): newPayload.SPM_OrgPath__c // "AF"
                        }
                    },
                    wd#Allowed_Worktag_Data: {
                        wd#Allowed_Worktag_Reference:{
                            wd#ID @("wd:type": "Region_Reference_ID"): newPayload.SPM_OrgPath__c // "AF"
                        }
                    }
                }
			}
        }        	
    }
}