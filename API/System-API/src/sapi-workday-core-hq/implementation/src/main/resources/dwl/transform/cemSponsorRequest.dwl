%dw 2.0
/*
* INT 103 - Mapping file request cem sponsor award
* 20240819 - Marius Paraschiv + Create mapping for cem sponsor award 
* 20240911 - Marius Paraschiv + Update mapping based on new change requests
* 20241018 - Marius Paraschiv + Update some fields based on new change requests
* 20241028 - Marius Paraschiv + Update other fields name according to change request
* 20241029 - Marius Paraschiv + Add mapping for field sponsor type
* 20241105 - Marius Paraschiv + Update mapping of award schedule based on new change requests
*/
import * from dw::core::Strings

ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var credentials = {
    wsse#Security @('env:mustUnderstand': '1'): {
        'wsse:UsernameToken': {
        'wsse:Username': Mule::p('workday.cemsponsor.username'),
        'wsse:Password' @('Type': 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText'): Mule::p('secure::workday.cemsponsor.password') }}}
fun customManagement(wdSponsor, wdGrant, wdAward, wdAschedule, nameValue) = do {
    fun sponsors(cemRef) = {
        env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': {
                wd#Get_Sponsors_Request @('wd:version': 'v42.2'): {
                    'wd:Request_References': {
                        'wd:Sponsor_Reference': {
                            'wd:ID' @('wd:type': 'Sponsor_ID') : wdSponsor
            }}}
    }}}
    fun grants(cemRef) = {
            env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': {
                wd#Get_Grants_Request @('wd:version':'v42.2'): {
                    'wd:Request_References': {
                        'wd:Grant_Reference': {
                            'wd:ID' @('wd:type': 'Grant_ID'): wdGrant
            }}}
    }}}
    fun awards(cemRef) = {
        env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': {
                wd#Get_Awards_Request @('wd:version': 'v42.2'): {
                    'wd:Request_References': {
                        'wd:Award_Reference': {
                            'wd:ID' @('wd:type': 'Award_Reference_ID') : wdAward
                    }},
                    'wd:Response_Group': {
                        'wd:Include_Reference': true,
                        'wd:Include_Award_Contract_data': true,
                        'wd:Include_Attachment_data': true
            }}
    }}}
    fun aschedules(cemRef) = {
            env#Envelope: { 
            'env:Header': credentials } ++ {
            'env:Body': {
                wd#Get_Award_Schedules_Request @('wd:version': 'v42.2'): {
                    'wd:Request_References': {
                        'wd:Award_Schedule_Reference': {
                            'wd:ID' @('wd:type': 'Award_Schedule_Reference_ID'): wdAschedule
                    }},
                    'wd:Response_Group': {
                        'wd:Include_Reference': true 
            }}
    }}}  
    ---
    nameValue match {
        case 'sponsors' -> sponsors(wdSponsor)
        case 'grants' -> grants(wdSponsor)
        case 'awards' -> awards(wdSponsor)
        case 'aschedules' -> aschedules(wdSponsor)
        else -> null 
    }
}
fun customManagementRef(customResp, nameValue, wdSchedule) = (
    do {
        fun nameRf(valueRes: String): Any = (valueRes) match {
            case 'Member States and its Entities' -> typeSpons ++ 'Member States'
            case 'Intergovernmental Organizations - UN Organizations' -> typeSpons ++ 'UNOrg'
            case 'Local Government' -> typeSpons ++ 'Local Govts'
            case 'Non-Government Organizations' -> typeSpons ++ 'Non Governmental Organizations'
            case 'Individuals' -> typeSpons ++ 'Individuals'
            case 'Intergovernmental Organizations' -> typeSpons ++ 'Intergovernmental Organizations'
            case 'Intergovernmental Organizations - Development Banks and Funds' -> typeSpons ++ 'Development Banks and Funds'
            case 'Philanthropic Foundations' -> typeSpons ++ 'Philanthropic Foundations'
            case 'Academic Institutions' -> typeSpons ++ 'Academic Institutions'
            case 'Partnerships' -> typeSpons ++ 'Partnerships'
            case 'Private Sector Entities' -> typeSpons ++ 'Private Sector Entities'
            case 'Parliamentarian' -> null
            else -> null
        }
        fun workerTag(worker, tag, contribute) = 'wd:Related_Worktags_by_Type_Data': {
            'wd:Worktag_Type_Reference': {
                'wd:ID' @('wd:type': 'Accounting_Worktag_Type_ID'): worker
            },
            'wd:Required_On_Transaction': false,
            'wd:Required_On_Transaction_For_Validation': false,
            'wd:Default_Worktag_Data' @('wd:Delete_Default_Value': 'false'): {
                'wd:Default_Worktag_Reference': {
                    'wd:ID' @('wd:type': tag): contribute
        }}}
        var account = wdSchedule.Envelope.Body.Put_Award_Schedule_Response
        var award = {
            'wd:Award_Reference_ID': customResp.CEM_AwardLongTitle__c,
            'wd:Award_Number': customResp.CEM_AwardNumber__c,
            'wd:Award_Name': customResp.CEM_Award_Name__c,
            'wd:Company_Reference': {
                'wd:ID' @('wd:type': 'Company_Reference_ID') : customResp.CEM_FO_ResponsibleWHOOrganization_External_ID__c
            },
            'wd:Award_Effective_Date': customResp.CEM_StartDate__c,
            'wd:Award_Signed_Date': customResp.CEM_Award_DateAgreementSigned__c,
            'wd:Purpose_Code_Reference': {
                'wd:ID' @('wd:type': 'Award_Purpose_Code_ID') : customResp.CEM_AwardPurpose__c
            },
            'wd:Sponsor_Reference': {
                'wd:ID' @('wd:type': 'Sponsor_ID'): customResp.CEM_Award_Contributor_External_ID__c
            },
            'wd:Bill_To_Sponsor_Reference': {
                'wd:ID' @('wd:type': 'Sponsor_ID'): customResp.CEM_Award_Contributor_External_ID__c
            },
            'wd:Currency_Reference': {
                'wd:ID' @('wd:type': 'Currency_ID'): customResp.CEM_FO_CurrencyIsoCode__c
            }
        }
        var typeSpons = "SPONSOR_TYPE_"
        var tagsData = 'wd:Related_Worktags_Data' @('wd:Replace_All': 'true'): workerTag('CUSTOM_ORGANIZATION_06', 'Custom_Organization_Reference_ID', 'Contributor_1000')
        	++ workerTag('REGION', 'Region_Reference_ID', '102')
        var refCemId = 'A' ++ (customResp.CEM_AwardNumber__c default '') ++ (customResp.CEM_Award_Name__c default '') ++ (substringBefore(customResp.CEM_Award_EndDate__c, "-") default '') ++ (substringBefore(customResp.CEM_Award_StartDate__c, "-") default '')
        var contacts = { 
            'wd:Address_Data' @('wd:Formatted_Address': customResp.CEM_Award_Contributor_BillingStreet__c, 'wd:Address_Format_Type': 'Basic', 'wd:Defaulted_Business_Site_Address': 'false', 'wd:Effective_Date': now() as Date): {
                'wd:Country_Reference': {
                    'wd:ID' @('wd:type': 'ISO_3166-1_Alpha-2_Code'): customResp.CEM_Award_Contributor_BillingCountryCode__c
                },
                'wd:Country_Region_Descriptor': 'Address Line 1',
                'wd:Address_Line_Data' @('wd:Type':'ADDRESS_LINE_1', 'wd:Descriptor': 'Address Line 1'): customResp.CEM_Award_Contributor_BillingStreet__c,
                'wd:Municipality': customResp.CEM_Award_Contributor_BillingCity__c,
                'wd:Usage_Data' @('wd:Public': 'true'): {
                    'wd:Type_Data' @('wd:Primary': 'true'): {
                        'wd:Type_Reference': {
                            'wd:ID' @('wd:type': 'Communication_Usage_Type_ID'): 'BUSINESS'
                        }
                    },
                    'wd:Use_For_Reference': {
                        'wd:ID' @('wd:type': 'Communication_Usage_Behavior_ID'): 'BILLING'
                    },
                    'wd:Use_For_Tenanted_Reference': {
                        'wd:ID' @('wd:type': 'Communication_Usage_Behavior_Tenanted_ID') : 'Billing'
        }}}}
        fun awardTag(award, tag, name) = ('wd:' ++ award) : {
            'wd:ID' @('wd:type': tag): name
        }
        var billSponsor = {
            'wd:Sponsor_Direct_Cost_Amount': customResp.CEM_FO_Amount__c * (1 - customResp.CEM_Award_PscPercent__c),
            'wd:Sponsor_Facilities_and_Administration_Amount': customResp.CEM_FO_Amount__c * customResp.CEM_Award_PscPercent__c,
            'wd:Authorized_Amount': customResp.CEM_FO_Amount__c,
            'wd:Award_Schedule_Reference': if (customResp.CEM_Award_Name__c startsWith ('AWD') != true) 
			    'wd:ID' @('wd:type': 'Award_Schedule_Reference_ID'): customResp.Cem_Award_Schedule_Id
			else
			    'wd:ID' @('wd:type': 'Award_Schedule_Reference_ID'): customResp.CEM_Award_Name__c,
            'wd:Revenue_Category_Reference': {
                'wd:ID' @('wd:type': 'Revenue_Category_ID'): 'RC_Voluntary_Contributions'
            },
            'wd:Deferred_Revenue': 0,
            'wd:Primary_Grant': 1,
            'wd:Grant_Reference': {
                'wd:ID' @('wd:type': 'Grant_ID'): refCemId,
            },
            'wd:Line_Amount': customResp.CEM_FO_Amount__c,
            'wd:Award_Line_Start_Date': customResp.CEM_Award_StartDate__c,
            'wd:Award_Line_End_Date': customResp.CEM_Award_EndDate__c,
            'wd:Default_Worktags_Reference': {
                'wd:ID' @('wd:type': 'Custom_Organization_Reference_ID'):  'Contributor_' ++  (customResp.CEM_Award_Contributor_External_ID__c default '')
        }}
        fun dataTag(account, refType, custom) = 'wd:Related_Worktags_by_Type_Data': {
            'wd:Worktag_Type_Reference': {
                'wd:ID' @('wd:type': 'Accounting_Worktag_Type_ID'): account,
            },
            'wd:Required_On_Transaction': 0,
            'wd:Required_On_Transaction_For_Validation': 0,
            'wd:Default_Worktag_Data': {
                'wd:Default_Worktag_Reference': {
                    'wd:ID' @('wd:type': refType): custom
        }}}
        fun subsponsor(customResp) = {
             env#Envelope: { 
                'env:Header': credentials } ++ {
                'env:Body': {
                    wd#Put_Sponsor_Request @('wd:Add_Only': 'true', 'wd:version': 'v42.2'): {
                        'wd:Sponsor_Data': {                   
                            'wd:Sponsor_ID': 'SPN-' ++ (customResp.CEM_Award_Contributor_External_ID__c default ''),
                            'wd:Sponsor_Reference_ID': customResp.CEM_Award_Contributor_External_ID__c,
                            'wd:Sponsor_Name': customResp.CEM_Award_Contributor_Name__c,
                            'wd:Sponsor_Type_Reference': {
                                'wd:ID' @('wd:type': 'Sponsor_Type_ID') : nameRf(customResp.CEM_Award_Contributor_RecordType_Develop__c)
                            },
                            'wd:Payment_Terms_Reference': {
                                'wd:ID' @('wd:type': 'Payment_Terms_ID') : 'Immediate'
                            },
                            'wd:Business_Entity_Data': {
                                'wd:Business_Entity_Name': customResp.CEM_Award_Contributor_Name__c,
                                'wd:Contact_Data': contacts
                            },
                            'wd:Customer_Status_Data': {
                                'wd:Customer_Status_Value_Reference': {
                                    'wd:ID' @('wd:type': 'Business_Entity_Status_Value_ID'): 'ACTIVE'
        }}} ++ tagsData }}}}
        fun subgrant(customResp) = {
             env#Envelope: { 
                'env:Header': credentials } ++ {
                'env:Body': {
                    wd#Put_Grant_Request @('wd:Add_Only': 'true', 'wd:version': 'v42.2'): {
                        'wd:Grant_Data': {
                            'wd:Grant_ID': refCemId,
                            'wd:Grant_Name': customResp.CEM_Award_Name__c,
                            'wd:Grant_is_Inactive': false,
                            'wd:Related_Worktags_Data': 
                                dataTag('FUND', 'Fund_ID', customResp.CEM_Fund_External_ID__c) ++
dataTag('CUSTOM_ORGANIZATION_07', 'Organization_Reference_ID', 'RO_' ++ (customResp.CEM_Award_WHO_ResponsibleWHOOrganization__c default '')) ++
dataTag('CUSTOM_ORGANIZATION_06', 'Organization_Reference_ID', 'Contributor_' ++ customResp.CEM_Award_Contributor_External_ID__c)
                }}
        }}}  

        fun aschedule(customResp) =  {
            env#Envelope: { 
                'env:Header': credentials } ++ {
                'env:Body': {
                    wd#Put_Award_Schedule_Request @('wd:Add_Only': 'true', 'wd:version': 'v42.2'): {
                        'wd:Award_Schedule_Data': {
                            'wd:Award_Schedule_Name': customResp.CEM_AwardLongTitle__c,
                            'wd:Award_Posting_Interval_Group_Reference': {
                                'wd:ID' @('wd:type': 'Award_Posting_Interval_Group_Reference_ID'): 'AWARD_POSTING_INTERVAL_GROUP_Annual'
                            },
                            'wd:Award_Period_Data': {
                            	'wd:Award_Period_Reference_ID':  'AWD_' ++ (customResp.CEM_Award_Name__c default ''),
                                'wd:Award_Period_Name': 1,
                                'wd:Award_Period_Number': 1,
                                'wd:Award_Interval_Data': {
                                    'wd:Award_Interval_Start_Date': customResp.CEM_Award_StartDate__c,
                                    'wd:Award_Interval_End_Date': customResp.CEM_Award_EndDate__c
                                } ++ awardTag('Award_Posting_Interval_Reference', 'Award_Posting_Interval_ID', 'AWARD_POSTING_INTERVAL-6-1') ++ 
                                awardTag('Award_Posting_Interval_Name_Reference', 'Award_Posting_Interval_Name_Reference_ID', 'AWARD_POSTING_INTERVAL_NAME-6-1'),
                                'wd:Is_Award_Contract_Start_Date': true,
                                'wd:Is_Award_Contract_End_Date': true
                }}}
        }}}
        fun subaward(customResp) = {
            env#Envelope: { 
                'env:Header': credentials } ++ {
                'env:Body': {
                    wd#Submit_Award_Request @('wd:Add_Only': 'true', 'wd:version': 'v42.2'): {
                        'wd:Award_Data': award ++ billSponsor
                }}
        }}
    ---
    nameValue match {
        case 'subsponsor' -> subsponsor(customResp) case 'subgrant' -> subgrant(customResp)
        case 'aschedule' -> aschedule(customResp) case 'subaward' -> subaward(customResp)
        else -> null 
    }
})

