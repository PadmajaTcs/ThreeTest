%dw 2.0
/*
* 20241011 - Marius Paraschiv + Update fields mapping of organization in conformity
*/
output application/xml  skipNullOn="everywhere"
ns wd urn:com.workday/wd
ns bsvc urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns xsd http://www.w3.org/2001/XMLSchema
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$)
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
        'wd:Organization_Add_Update' @("xmlns:wd":bsvc, "wd:version": "v41.2"): {
            'wd:Organization_Data' @('wd:Effective_Date': '1900-01-01'): {
                'wd:Organization_Reference_ID': newPayload.SPM_Abbreviations__c,
                'wd:Include_Organization_ID_in_Name': false,
                'wd:Organization_Name': newPayload.Name, 
                'wd:Availability_Date': newPayload.SPM_EffectiveDate__c, 
                'wd:Include_Organization_Code_In_Name': false,
                'wd:Organization_Code': newPayload.SPM_Abbreviations__c, 
                'wd:Include_Leader_In_Name': false,
                'wd:Job_Management_Enabled': false,
                'wd:Position_Management_Enabled': true,
                'wd:Superior_Organization_Reference': {
                    'wd:ID' @("wd:type": "Organization_Reference_ID") : (if(!isBlank(newPayload.ampi__Parent_Activity__r.SPM_OrgUnit__r.External_ID__c)) newPayload.ampi__Parent_Activity__r.SPM_OrgUnit__r.External_ID__c else newPayload.ampi__Parent_Activity__r.SPM_OwningOrgUnit__c.External_ID__c) replace "CEM_INT_" with ""
                },
                'wd:Organization_Type_Reference': {
                    'wd:Organization_Type_Name': "Supervisory"
                },
                'wd:Organization_Subtype_Reference': {
                    'wd:Organization_Subtype_Name': newPayload.SPM_OrgUnitType__c 
                },
                'wd:Organization_Visibility_Reference': {
                    'wd:Organization_Visibility_Name': "Everyone"
                },
                'wd:Primary_Business_Site_Reference': {
                    'wd:ID' @("wd:type": "Location_ID") : if(!isBlank(newPayload.ampi__Parent_Activity__r.SPM_OrgUnit__r.SPM_Location__c)) newPayload.ampi__Parent_Activity__r.SPM_OrgUnit__r.SPM_Location__c else newPayload.ampi__Parent_Activity__r.SPM_OwningOrgUnit__r.SPM_Location__c 
                },
                'wd:Add_Container_Organization_Reference': if(!isBlank(newPayload.ampi__Parent_Activity__r.SPM_OwningOrgUnit__c.External_ID__c)) {
                    'wd:ID' @("wd:type": "Organization_Reference_ID") : newPayload.ampi__Parent_Activity__r.SPM_OwningOrgUnit__c.External_ID__c replace "CEM_INT_" with ""
                } else null
            }
        }        	
    }
}