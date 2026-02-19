%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
/*
* Creating the Post Request Payload
* 2024-01-23 + Srinu Kayakokula + Creating the Post Request Payload
* Updated the Post Request Payload
* 2024-04-22 Aurelia Cadar
*/
---
env#Envelope @("xmlns:xsd":"http://www.w3.org/2001/XMLSchema", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    "env:Header":{
        "wsse:Security" @("env:mustUnderstand": 1):{
            "wsse:UsernameToken":{
                "wsse:Username": Mule::p('workday.bankBranches.username'),
                "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): Mule::p('secure::workday.bankBranches.password')
            }
        }
    },
    "env:Body":{
        wd#Get_Bank_Institution_Record_Branches_Request @("wd:version":"v42.0"):{
        	"wd:Response_Filter": {
        		("wd:As_Of_Effective_Date": vars.eventQueryParams.As_Of_Effective_Date) if (!isEmpty(vars.eventQueryParams.As_Of_Effective_Date)),
        		("wd:As_Of_Entry_DateTime": vars.eventQueryParams.As_Of_Entry_DateTime) if (!isEmpty(vars.eventQueryParams.As_Of_Entry_DateTime)),
                "wd:Page": vars.page,
                "wd:Count": 999
                
            },
            "wd:Request_Criteria": {
                "wd:Country_Reference":  (vars.eventQueryParams.countryCodes splitBy(",")) map {
                   "wd:ID" @("wd:type": "ISO_3166-1_Alpha-3_Code"): $
                }
            }

        }
    }
}