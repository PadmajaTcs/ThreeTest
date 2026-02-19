%dw 2.0
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns bsvc urn:com.workday/bsvc
/*
* 20250724 - ramya shenoy - initial implementation for INT-24-2-AA+
*/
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
        bsvc#Get_Integration_Events_Request @("bsvc:version":"v39.2") : {
            bsvc#Request_References: {
                bsvc#Integration_Event_Reference: {
                    bsvc#ID @("bsvc:type" : "WID"): (payload.wdInstanceId default "")
                }
            }
        }
    }
}
