%dw 2.0
/*
 * 20250910 - Aurelia Cadar - Status request mapping file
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
        wd#Get_Integration_Events_Request @("wd:version":"v44.1") : {
            wd#Request_References @("wd:Ignore_Invalid_References":"true"): {
                wd#Integration_Event_Reference: {
                    wd#ID @("wd:type" : "WID"): (payload.wdInstanceId default "")
                }
            }
        }
    }
}
