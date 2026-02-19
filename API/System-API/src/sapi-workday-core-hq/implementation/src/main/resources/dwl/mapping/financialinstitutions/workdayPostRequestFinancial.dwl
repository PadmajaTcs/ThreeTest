%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
/*
* Creating the Post Request Payload
* 2024-03-15 + Srinu Kayakokula + Creating the Post Request Payload
*/
---
env#Envelope @("xmlns:xsd":"http://www.w3.org/2001/XMLSchema", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    "env:Header":{
        "wsse:Security" @("env:mustUnderstand": 1):{
            "wsse:UsernameToken":{
                "wsse:Username": Mule::p('workday.financialInstitutions.username'),
                "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): Mule::p('secure::workday.financialInstitutions.password')
            }
        }
    },
    "env:Body":{
        wd#Get_Financial_Institutions_Request @("wd:version":"v41.1"):{
            "wd:Response_Filter": {
                ("wd:As_Of_Effective_Date": vars.eventQueryParams.asOfEffectiveDate) if !(isEmpty(vars.eventQueryParams.asOfEffectiveDate)),
                ("wd:As_Of_Entry_DateTime": vars.eventQueryParams.asOfEntryDateTime) if !(isEmpty(vars.eventQueryParams.asOfEntryDateTime)),
                "wd:Page": vars.page,
                "wd:Count": 999
            },
            "wd:Response_Group": {
                "wd:Include_Reference": true
            }

        }
    }
}