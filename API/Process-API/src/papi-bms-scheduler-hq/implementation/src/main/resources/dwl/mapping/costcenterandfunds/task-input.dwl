%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
/*
* Creating the post Request Payload
* 2024-04-04 + Abhilash 
*/
---
env#Envelope @("xmlns:xsd":"http://www.w3.org/2001/XMLSchema", "xmlns:wsse":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): {
    "env:Header":{
        "wsse:Security" @("env:mustUnderstand": 1):{
            "wsse:UsernameToken":{
                "wsse:Username": Mule::p("workday.costcenterandfunds.financialmanagement.username"),
                "wsse:Password" @("Type":"http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): Mule::p('secure::workday.costcenterandfunds.password')
            }
        }
    },
    "env:Body":{
        wd#Get_Organizations_Request @("wd:version":"v41.1"):{
		    "wd:Request_Criteria":{
			    "wd:Organization_Type_Reference": {
			        "wd:ID" @("wd:type":"Organization_Type_ID"): "Workplan_Task"
				},
				"wd:Include_Inactive": true
			},
            "wd:Response_Filter": {
                "wd:As_Of_Effective_Date": vars.As_Of_Effective_Date,
                "wd:As_Of_Entry_DateTime": vars.As_Of_Entry_DateTime,
                "wd:Page": vars.taskPage,
                "wd:Count": 999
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