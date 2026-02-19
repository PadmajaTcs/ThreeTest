%dw 2.0
/*
 * 20251014 - Aurelia Cadar - Processes request mapping file
 */
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
---
env#Envelope: {
    env#Header: {
        wsse#Security @("env:mustUnderstand":"1") : {
            wsse#UsernameToken: {
                wsse#Username: vars.auth.username,
                wsse#Password: vars.auth.password
            }
        }
    },
    env#Body: {
        wd#Get_Import_Processes_Request @("wd:version":"v45.0") : {
            wd#Request_References: {
                wd#Import_Process_Reference: {
                    wd#ID @("wd:type" : "WID"): (payload.wdInstanceId default "")
                }
            }
        }
    }
}
