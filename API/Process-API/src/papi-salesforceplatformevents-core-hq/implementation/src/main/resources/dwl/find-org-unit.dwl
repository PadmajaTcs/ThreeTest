%dw 2.0
/*
* 20240830 - Marius Paraschiv + Update version of get organization
* 20241014 - Marius Paraschiv + Update mapping based on wd request
*/
output application/xml
ns bsvc urn:com.workday/bsvc
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
var newPayload = (flatten(vars.salesforceEntries)) reduce ($+$)
---
env#Envelope @("xmlns:bsvc":bsvc): {
    env#Header:{
        wsse#Security @("env:mustUnderstand":"1"): {
            "wsse:UsernameToken": {
                "wsse:Username": "",
                "wsse:Password": ""
            }
        }
    },
    env#Body:{
       'wd:Get_Organizations_Request' @("xmlns:wd": "urn:com.workday/bsvc","wd:version": "v41.2"): {
            'wd:Request_References' @("wd:Skip_Non_Existing_Instances": "true"): {
                'wd:Organization_Reference': {
                    'wd:ID' @("wd:type": "Organization_Reference_ID") : newPayload.ampi__Parent_Activity__r.SPM_OrgUnit__r.External_ID__c replace "CEM_INT_" with ""
                }
            },
            'wd:Response_Group': {
                'wd:Include_Roles_Data': false,
                'wd:Include_Hierarchy_Data': false,
                'wd:Include_Supervisory_Data': false,
                'wd:Include_Staffing_Restrictions_Data': false
            }
        }
    }
}