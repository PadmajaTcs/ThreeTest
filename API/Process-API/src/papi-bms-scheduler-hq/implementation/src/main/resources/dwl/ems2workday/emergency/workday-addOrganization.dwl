%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
---
 {
	env#Envelope: {
		env#Header: {
			wsse#Security @(env#mustUnderstand: "1"): {
				wsse#UsernameToken: {
					wsse#Username: p('workday.emergency.user'),
					wsse#Password: p('secure::workday.emergency.password')
				}
			}
		},
		env#Body: {
			wd#Organization_Add_Update @(wd#version: "v40.2"): {
				wd#Organization_Data: {
                    wd#Organization_Reference_ID: "EMS2_Emergency_" ++ payload.id,
                    wd#Organization_Name:payload.occurrencename,
                    wd#Availability_Date:payload.modifieddate,
					wd#Organization_Type_Reference: {
						wd#Organization_Type_Name: "Emergency Event"
					},
				
                wd#Organization_Subtype_Reference: {
						wd#Organization_Subtype_Name: "Emergency Event"
					},
                    wd#Organization_Visibility_Reference: {
						wd#Organization_Visibility_Name: "Everyone"
					}
				
			}
		}
	}
    }
 }
