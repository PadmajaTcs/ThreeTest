%dw 2.0
/*
* 20250708 - shubham singh - original version - prepared request payload
* 20250902 - shubham singh - mapping updated according to mapping sheet
* 20240902 - shubham singh - new element added in mapping
* 20250924 - shubham singh - skipNullOn added
*/
var credentials = {
    "username" : Mule::p("workday.poClosure.username")
}
output application/xml skipNullOn="everywhere"
---
{
    "env:Envelope" @("xmlns:env":"http://schemas.xmlsoap.org/soap/envelope/","xmlns:wsse" : "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd")  : {
        "env:Header" : {
            "wsse:Security" @("env:mustUnderstand" : "1") : {
                "wsse:UsernameToken" : {
                    "wsse:Username" : credentials.username,
                    "wsse:Password" @("Type" : "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText") : ""
                }
            }
        },
        "env:Body" : {
            "wd:Submit_Procurement_Mass_Close_Request" @("xmlns:wd" : "urn:com.workday/bsvc") : {
            	"wd:Business_Process_Parameters" : {
                    "wd:Auto_Complete" : true
                },
                "wd:Procurement_Mass_Close_Data" : {
                    "wd:Company_or_Company_Hierarchy_Reference" : {
                        "wd:ID" @("wd:type" : "Organization_Reference_ID") : payload.companyReferenceId
                    },
                    "wd:Procurement_Document_Type_Reference" : {
                        "wd:ID" @("wd:type" : "Procurement_Document_Type_ID") : payload.procurementDocumentTypeId
                    },
                    "wd:Procurement_Mass_Close_Request_Name" : payload.procurementMassCloseRequestName,
                    "wd:Memo" : payload.memo,
                    "wd:Procurement_Mass_Close_Line_Data" : {
                        "wd:Business_Document_Reference" : {
                            "wd:ID" @("wd:type" : "Document_Number") : payload.documentNumber
                        },
                        "wd:Memo" : payload.memo
                    }
                }
            }
        }
    }
}