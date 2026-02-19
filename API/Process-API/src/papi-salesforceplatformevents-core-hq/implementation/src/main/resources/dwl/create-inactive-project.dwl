%dw 2.0
/*
* 20240826 - Marius Paraschiv + Update mapping in conformity with requirement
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
        wd#Submit_Project_Request:{
            wd#Project_Data:{
                wd#Workday_Project_ID: if(!isBlank(newPayload.SPM_WorkplanProjectNumber__c)) newPayload.SPM_WorkplanProjectNumber__c else if (!isBlank(newPayload.SPM_WorkforcePlanNumber__c)) newPayload.SPM_WorkforcePlanNumber__c else "",
                wd#Project_Hierarchy_Reference: {
                    wd#ID @("wd:type": "Project_Hierarchy_ID"): "ALL_PROJECTS"
                },
                wd#Project_Name: newPayload.Name,
                wd#Worktag_Only: 0,
                wd#Inactive: if (!isBlank(newPayload.SPM_EndDate__c)) (if (newPayload.SPM_EndDate__c  >= now() as String {format: "yyyy-MM-dd"} and lower(newPayload.SPM_Status__c) == "closed") 1 else 0) else 0,
                wd#Project_State_Reference: {
                    wd#ID @("wd:type": "Project_State_ID") : "PROJECT_STATE_PROJECT"
                },
                wd#Include_Project_ID_in_Name: 1,
	            wd#Start_Date: newPayload.SPM_StartDate__c,
	            wd#End_Date: newPayload.SPM_EndDate__c,
	            wd#Worktags_Data: {
	                wd#Related_Worktags_by_Type_Data:{
	                    //set to fixed value, as described in the design document, Mapping F12
	                    wd#Worktag_Type_Reference:{
	                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_ORGANIZATION_02",
	                    },
	                    wd#Required_On_Transaction: 1,
	                    wd#Required_On_Transaction_For_Validation: 1
	                },
	                wd#Related_Worktags_by_Type_Data:{
	                    wd#Worktag_Type_Reference:{
	                        wd#ID @("wd:type": "Worktag_Type_ID"): "CUSTOM_WORKTAG_4",
	                    },
	                    wd#Required_On_Transaction: 1,
	                    wd#Required_On_Transaction_For_Validation: 1,
                        wd#Default_Worktag_Data: {
                            wd#Default_Worktag_Reference: if (!isBlank(newPayload.SPM_EmergencyGrade__c)) {
                                wd#ID @("wd:type": "Custom_Worktag_4_ID"): newPayload.SPM_EmergencyGrade__c match {
									    case "Grade 1" -> "G1"
										case "Grade 2" -> "G2"
									    case "Grade 3" -> "G3"
									    case "Non-Graded" -> "Ungraded"
									    case "Protracted 1" -> "P1"
									    case "Protracted 2" -> "P2"
									    case "Protracted 3" -> "P3"
										else -> ""
								}
                            } else null
                        },
                        wd#Allowed_Worktag_Data: {
                            wd#Allowed_Worktag_Reference: if (!isBlank(newPayload.SPM_EmergencyGrade__c)) {
                                wd#ID @("wd:type": "Custom_Worktag_4_ID"): newPayload.SPM_EmergencyGrade__c match {
									    case "Grade 1" -> "G1"
										case "Grade 2" -> "G2"
									    case "Grade 3" -> "G3"
									    case "Non-Graded" -> "Ungraded"
									    case "Protracted 1" -> "P1"
									    case "Protracted 2" -> "P2"
									    case "Protracted 3" -> "P3"
										else -> ""
								}
                            } else null
                        }
	                }
	        	}
        	}
    	}
    }
}