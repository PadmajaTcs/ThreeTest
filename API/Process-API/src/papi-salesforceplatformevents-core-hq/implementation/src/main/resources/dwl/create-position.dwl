%dw 2.0
/*
* 20240829 - Marius Paraschiv + Update mapping for multiple fields in conformity with new requirement
* 20241017 - Marius Paraschiv + Create function of mapping and update fields in conformity
* 20250401 - Marius Paraschiv + Update mapping without custom organization assignment data
* 20250930 - Marius Paraschiv + Add extra parentheses for match case array scenarios
* 20251023 - Marius Paraschiv + Update the mapping properties regarding create position event
*/
output application/xml
import * from dw::core::Strings
fun orgPositionCreate(posOrgRef, officeRef) = ( do {
        ns wd urn:com.workday/wd
        ns bsvc urn:com.workday/bsvc
        ns env http://schemas.xmlsoap.org/soap/envelope/
        ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
        fun employeeRef(roleGrade) = roleGrade match {
            case enter if ((Mule::p('28.properties.reference') splitBy(',')) contains enter) -> Mule::p('28.properties.iprefs')
            case transform if ((Mule::p('28.properties.localtrs') splitBy(',')) contains transform) -> Mule::p('28.properties.prods')
            case grid if ((Mule::p('28.properties.grades') splitBy(',')) contains grid) -> Mule::p('28.properties.gradepts')
            else -> null
        }  
        fun workerRef(workInf) = workInf match {
            case enter if ((Mule::p('28.properties.staffs') splitBy(',')) contains enter) -> Mule::p('28.properties.enterprise')
            case grid if ((Mule::p('28.properties.consultant') splitBy(',')) contains grid) -> Mule::p('28.properties.intern')
            else -> null
        }
        fun companyRef(inputRf) = inputRf match {
            case 'WHO' -> Mule::p('28.properties.cowho') case 'UNAIDS' -> Mule::p('28.properties.coai')
            case 'UNICC' -> Mule::p('28.properties.unicc') case 'UNITAID' -> Mule::p('28.properties.unitaids')
            case 'IARC' -> Mule::p('28.properties.corc') case 'SHI' -> Mule::p('28.properties.cosh')
            else -> null
        }
    ---
    if (posOrgRef != null) env#Envelope: {
    env#Header:{
        wsse#Security @("env:mustUnderstand":"1"): {
            "wsse:UsernameToken": {
                "wsse:Username": "",
                "wsse:Password": ""
            }
        }
    },
    env#Body:{
        'wd:Create_Position_Request' @("xmlns:wd": "urn:com.workday/bsvc", "wd:version": "v41.2"): {
            'wd:Business_Process_Parameters': {
                'wd:Auto_Complete': 1,
                'wd:Run_Now': 1
            },
            'wd:Create_Position_Data': {
                'wd:Supervisory_Organization_Reference': {
                        'wd:ID' @("wd:type": "Organization_Reference_ID") : posOrgRef.ampi__Parent_Activity__r.SPM_OrgUnit__r.External_ID__c replace "CEM_INT_" with "", 
                },
                'wd:Position_Data': {
                    'wd:Job_Posting_Title': trim((posOrgRef.SPM_Role__r.Name splitBy "-")[0])
                },
                'wd:Position_Group_Restrictions_Data': {
                    'wd:Availability_Date': posOrgRef.ampi__Planned_Start_Date__c, 
                    'wd:Earliest_Hire_Date': posOrgRef.ampi__Planned_Start_Date__c,
                    'wd:Job_Profile_Reference': {
                        'wd:ID' @("wd:type": "Job_Profile_ID") : posOrgRef.SPM_Role__r.SPM_ExternalID__c,// "STF_102195"
                    },
                    'wd:Location_Reference': {
                        'wd:ID' @("wd:type": "Location_ID") : posOrgRef.ampi__Parent_Activity__r.SPM_OrgUnit__r.SPM_Location__c ,
                    },
                    'wd:Worker_Type_Reference': {
                        'wd:ID' @("wd:type": "Worker_Type_ID") : workerRef(posOrgRef.SPM_ContractType__c)
                    },
                    'wd:Time_Type_Reference': {
                        'wd:ID' @("wd:type": "Position_Time_Type_ID") : if (substringBefore(posOrgRef.SPM_FTE__c, '%') as Number == 100)
                            Mule::p('28.properties.fulltime')
                        else if ((substringBefore(posOrgRef.SPM_FTE__c, '%') as Number) < 100)
                            Mule::p('28.properties.parttime')
                         else null      
                    },
                    'wd:Position_Worker_Type_Reference': {
                        'wd:ID' @("wd:type": "Employee_Type_ID") : employeeRef(posOrgRef.SPM_Role__r.SPM_Grade__c)
                }},
                'wd:Edit_Assign_Organization_Sub_Process': {
                    'wd:Business_Sub_Process_Parameters': {
                        'wd:Auto_Complete': 1
                    },
                    'wd:Position_Organization_Assignments_Data': {
                       'wd:Company_Assignments_Reference': {
                           'wd:ID' @("wd:type": "Company_Reference_ID") : companyRef(posOrgRef.SPM_OrgUnit__r.OwningEntity__c),
                       },
                       'wd:Cost_Center_Assignments_Reference': {
                           'wd:ID' @("wd:type": "Cost_Center_Reference_ID") : posOrgRef.SPM_First_Level_Supervisor_Org_Unit__r.SPM_CostCenter_External_ID__c
                       },
                       'wd:Region_Assignments_Reference': {
                           'wd:ID' @("wd:type": "Region_Reference_ID") : officeRef.External_ID__c replace "CEM_INT_" with "" 
                       },
                       'wd:Custom_Organization_Assignment_Data': {
                           'wd:Custom_Organization_Assignment_Reference': {
                               'wd:ID' @("wd:type": "Organization_Reference_ID") : posOrgRef.SPM_Duty_Station__r.SPM_ExternalID__c
                           }
                       }
                    }
                },
                'wd:Assign_Pay_Group_Sub_Process': {
                    'wd:Business_Sub_Process_Parameters': {
                        'wd:Auto_Complete': 1
                    },
                    'wd:Assign_Pay_Group_Data': {
                        'wd:Pay_Group_Reference': {
                            'wd:ID' @("wd:type": "Organization_Reference_ID") : if (workerRef(posOrgRef.SPM_ContractType__c) == 'CW') 'WHO_WEEKLY' else "WHO_MONTHLY"
                    }}
                }}
            }}
        }
        else null
    })
---
orgPositionCreate((flatten(vars.salesforceEntries)) reduce ($+$), (flatten(vars.majorOffice)) reduce ($+$))

