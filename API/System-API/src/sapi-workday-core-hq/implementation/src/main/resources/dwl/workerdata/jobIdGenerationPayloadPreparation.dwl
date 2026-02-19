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
					wsse#Username: p('workday.workerData.username'),
					wsse#Password: p('secure::workday.workerdata.password')
				}
			}
		},
		env#Body: {
			wd#Launch_Integration_Event_Request @(wd#version: "v41.2"): {
				wd#Integration_System_Reference: {
                        wd#ID @(wd#"type": "Integration_System_ID"): "INT126c_AdHoc"
                
                    },
					
                   wd# Integration_Launch_Parameter_Data: {
				wd#Launch_Parameter_Reference: {
                        wd#ID @(wd#"type": "Workday_Launch_Parameter_Name", wd#"parent_id": "Core Connector: Date Launch Parameters", wd#"parent_type": "Workday_Integration_Service_Name"): "As Of Entry Moment"
                
                    },
            wd#Launch_Parameter_Value_Data: {
                        wd#DateTime : vars.effectivedate as DateTime
                    }
					},
                wd#Integration_Launch_Parameter_Data: {
				wd#Launch_Parameter_Reference: {
                        wd#ID @(wd#"type": "Workday_Launch_Parameter_Name", wd#"parent_id": "Core Connector: Date Launch Parameters", wd#"parent_type": "Workday_Integration_Service_Name"): "Effective Date"
                
                    },
            wd#Launch_Parameter_Value_Data: {
                        wd#Date : vars.effectivedate as Date
                    }
					},
                    wd#Integration_Launch_Parameter_Data: {
				wd#Launch_Parameter_Reference: {
                        wd#ID @(wd#"type": "Workday_Launch_Parameter_Name", wd#"parent_id": "Core Connector: Date Launch Parameters", wd#"parent_type": "Workday_Integration_Service_Name"): "Last Successful As Of Entry Moment"
                
                    },
            wd#Launch_Parameter_Value_Data: {
                        wd#DateTime : vars.lastupdate as DateTime
                    }
					},
            wd#Integration_Launch_Parameter_Data: {
				wd#Launch_Parameter_Reference: {
                        wd#ID @(wd#"type": "Workday_Launch_Parameter_Name", wd#"parent_id": "Core Connector: Date Launch Parameters", wd#"parent_type": "Workday_Integration_Service_Name"): "Last Successful Effective Date"
                
                    },
            wd#Launch_Parameter_Value_Data: {
                        wd#Date : vars.lastupdate as Date
                    }
					}
            }
				
			}
		}
    }
