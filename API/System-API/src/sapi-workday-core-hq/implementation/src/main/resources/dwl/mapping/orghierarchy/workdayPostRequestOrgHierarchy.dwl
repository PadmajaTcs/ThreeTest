%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
/*
* Creating the Post Request Payload
* 2024-01-23 + Srinu Kayakokula + Creating the Post Request Payload
*/
---
env#Envelope @("xmlns:xsd":"http://www.w3.org/2001/XMLSchema", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    "env:Header":{
        "wsse:Security" @("env:mustUnderstand": 1):{
            "wsse:UsernameToken":{
                "wsse:Username": Mule::p('workday.orgHierarchy.username'),
                "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): Mule::p('secure::workday.orgHierarchy.password')
            }
        }
    },
    "env:Body":{
        wd#Get_Organizations_Request @("wd:version":"v41.1"):{
            ("wd:Request_Criteria": {
                "wd:Organization_Type_Reference" @("wd:Descriptor":"string"): {
                 "wd:ID" @("wd:type": "Organization_Type_ID"): vars.eventQueryParams.organizationTypeId
                },
                "wd:Include_Inactive": true
            }) if !isEmpty(vars.eventQueryParams.organizationTypeId),
            "wd:Response_Filter": {
             /*    "wd:As_Of_Effective_Date": "2024-02-07+00:00",
                "wd:As_Of_Entry_DateTime": "2024-02-07T07:16:36", */
                ("wd:Page": vars.eventQueryParams.page) if !isEmpty(vars.eventQueryParams.page),
                ("wd:Count": if ((vars.eventQueryParams.count) < 999) vars.eventQueryParams.count else 999) if !isEmpty(vars.eventQueryParams.count)
            },
            "wd:Response_Group": {
                "wd:Include_Roles_Data": true,
                "wd:Include_Hierarchy_Data": true,
                "wd:Include_Supervisory_Data": true,
                "wd:Include_Staffing_Restrictions_Data": true           
                 }
        }
    }
}