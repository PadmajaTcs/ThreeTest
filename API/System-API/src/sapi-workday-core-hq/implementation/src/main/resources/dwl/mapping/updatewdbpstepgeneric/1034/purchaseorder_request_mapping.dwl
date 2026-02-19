%dw 2.0
/*
 * #20250617 - Sunip Bhattacharyya - request payload for workday mapping 1034
 * #20250508 - Shubham Singh - comment query updated
 */
output application/xml
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc

---
env#Envelope: {
  env#Header: {
    wsse#Security @(env#mustUnderstand: "1"): {
      wsse#UsernameToken: {
        wsse#Username: p('workday.updateWdBpStepGeneric.1034.username'),
        wsse#Password @("Type": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): p('secure::workday.updateWdBpStepGeneric.1034.password')
      }
    }
  },
  env#Body: {
    wd#Approve_Business_Process_Request @(wd#version: "v44.0"): {
      wd#Event_Reference:  {
        wd#ID @("wd:type": "WID"): payload.eventWid
      },
      wd#Approve_Business_Process_Data: {
        wd#Comment:  if(payload.gsmStatus == "1") "Passed" else payload.comment  default ""  
      }
    }
  }
}