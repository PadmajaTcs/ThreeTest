%dw 2.0
/*
* INT 177 - Mapping file request edit position
* 20240710 - Marius Paraschiv + Mapping the payload for request body
*/
output application/xml skipNullOn="everywhere"
import * from dw::core::Strings
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
fun editPosition(editPositionRef: Any, value: String) = (
    do {
        var credentials = {
            'wsse:Security' @('env:mustUnderstand': '1', 'xmlns:wsse':'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd'): {
            'wsse:UsernameToken': {
                'wsse:Username': Mule::p('workday.editposition.username'),
                'wsse:Password' @('Type': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText'): Mule::p('secure::workday.editposition.password')
            }}
        }
        var itemEdit = editPositionRef[0]
        var group = 'wd:Response_Group': {
            'wd:Include_Reference': true,
            'wd:Include_Position_Definition_Data': true,
            'wd:Include_Position_Restrictions_Data': true,
            'wd:Include_Position_Restriction_Working_Hours_Details_Data': true,
            'wd:Include_Default_Compensation_Data': true,
            'wd:Include_Default_Position_Organization_Assignment_Data': true,
            'wd:Include_Worker_For_Filled_Positions_Data': true,
            'wd:Include_Qualifications': true,
            'wd:Include_Job_Requisition_Data': true,
            'wd:Include_Job_Requisition_Attachments': true
        }
        fun contractRef(contract: String): String = (contract) match {
            case 'Staff contract (fixed-term appointment)' -> 'Employee'
            case 'Staff contract (temporary-term appointment)' -> 'Employee'
            case 'Secondment (direct pay)' -> 'Employee'
            case 'Secondment (non-direct pay)' -> 'Employee'
            case 'Junior Professional Officer (JPO)' -> 'Employee'
            case 'Interagency Loan/Secondment' -> 'Employee'
            case 'Special Service Agreement' -> 'Employee'
            case 'Intern' -> 'Contingent Worker'
            case 'UN Volunteer' -> 'Contingent Worker'
            case 'Standby Partner' -> 'Contingent Worker'
            case 'Loan/Secondment from non-UN' -> 'Contingent Worker'
            case 'Consultant' -> 'Contingent Worker'
            else -> ''
        }
        var fte = if (substringBefore(itemEdit.SPM_FTE__c, '%') as Number == 100)
                time: 'Full_time'
            else if ((substringBefore(itemEdit.SPM_FTE__c, '%') as Number) < 100)
                time: 'Part_time'
            else 
                null       
        fun workerWd(workerRef) =  env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': 
                'wd:Move_Workers_By_Organization_Request' @('xmlns:wd': 'urn:com.workday/bsvc', 'wd:version': 'v39.0'): {
                'wd:Business_Process_Parameters': {
                    'wd:Auto_Complete': true,
                    'wd:Run_Now': true
                },
                'wd:Move_Workers_By_Organization_Data': {
                    'wd:Effective_Date': itemEdit.SPM_EffectiveDate__c,
                    'wd:From_Organization_Reference': {
                        'wd:ID' @('wd:type': 'Organization_Reference_ID'): itemEdit.ampi__Parent_Activity__r.SPM_OrgUnit__r.External_ID__c
                    },
                    'wd:Move_Workers_By_Organization_Position_Data': {
                        'wd:Position_to_Move_Reference': {
                            'wd:ID' @('wd:type': 'Position_ID'): itemEdit.Name
                        }, 
                        'wd:Worker_for_Position_Reference': {
                            'wd:ID' @('wd:type': 'Employee_ID'): itemEdit.SPM_OccupantName__r.SPM_EmployeeNumber__c
                        }
                    },
                    'wd:To_Organization_Reference': {
                        'wd:ID' @('wd:type': 'Organization_Reference_ID'): itemEdit.ampi__Parent_Activity__r.SPM_OrgUnit__rExternal_ID__c
                    }
                }
            }
        }
        fun assignWd(assignmentRef) = env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': 
                'wd:Change_Organization_Assignments_Request' @('xmlns:wd': 'urn:com.workday/bsvc',
                    'wd:version': 'v42.1'): {
                    'wd:Business_Process_Parameters': {
                        'wd:Auto_Complete': true,
                        'wd:Run_Now': true
                    },
                    'wd:Change_Organization_Assignments_Data' @('wd:Effective_Date': itemEdit.SPM_EffectiveDate__c): {
                        'wd:Position_Reference': {
                            'wd:ID' @('wd:type': 'Position_ID'):  itemEdit.Name,
                        },
                        'wd:Position_Organization_Assignments_Data': {
                            'wd:Custom_Organization_Assignment_Data'  @('wd:Delete': 'false'): {
                                'wd:Custom_Organization_Assignment_Reference': {
                                    'wd:ID' @('wd:type': 'Custom_Organization_Reference_ID'): itemEdit.SPM_Duty_Station__r.SPM_ExternalID__c
                                }
                            }
                        },
                        'wd:Check_Position_Budget_Sub_Process': {
                            'wd:Business_Sub_Process_Parameters': {
                                'wd:Skip': true
                            }
                        }
                    }
                }
            }
        fun restrictWd(restrictRef) = env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': 
                'wd:Edit_Position_Restrictions_Request' @('xmlns:wd': 'urn:com.workday/bsvc',
                    'wd:version': 'v39.0'): {
                    'wd:Business_Process_Parameters': {
                        'wd:Auto_Complete': true
                    },
                    'wd:Edit_Position_Restrictions_Data': {
                        'wd:Position_Reference': {
                            'wd:ID' @('wd:type': 'Position_ID'): itemEdit.Name,
                        },
                        'wd:Edit_Position_Restriction_Event_Data': {
                            'wd:Position_Data': {
                                'wd:Job_Posting_Title': itemEdit.SPM_Role__r.Name
                            },
                            'wd:Position_Group_Restrictions_Data': {
                                'wd:Availability_Date': itemEdit.ampi__Planned_Start_Date__c,
                                'wd:Earliest_Hire_Date': itemEdit.ampi__Planned_Start_Date__c,
                                'wd:Job_Profile_Reference': {
                                    'wd:ID' @('wd:type': 'Job_Profile_ID'): itemEdit.SPM_Role__r.SPM_ExternalID__c,
                                },
                                'wd:Worker_Type_Reference': {
                                    'wd:ID' @('wd:type': 'Worker_Type_ID'): contractRef(itemEdit.SPM_ContractType__c),
                                },
                                'wd:Time_Type_Reference': {
                                    'wd:ID' @('wd:type': 'Position_Time_Type_ID'): fte.time,
                                }
                            }
                        }
                    }
                }
            }
        fun positionWd(editPositionRef) =  env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': 
                'wd:Get_Positions_Request' @('xmlns:wd': 'urn:com.workday/bsvc',
                    'wd:version': 'v42.1'): {
                    'wd:Request_References' @('wd:Skip_Non_Existing_Instances': true,
                    'wd:Ignore_Invalid_References': true
                    ):  
                    'wd:Positions_Reference': {
                        'wd:ID' @('wd:type': 'Position_ID'): itemEdit.Name
                    }
                } ++ group 
            }
     ---
    value match {
        case 'position' -> positionWd(editPositionRef)
        case 'restrict' -> restrictWd(editPositionRef)   
        case 'assign' -> assignWd(editPositionRef) 
        case 'worker' -> workerWd(editPositionRef) 
        else -> null
    } 
})
---
editPosition(payload, vars.itemWd)
