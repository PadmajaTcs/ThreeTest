%dw 2.0
/*
 * #20250708 - Abhishek Ramesh Sonavane - request body mapping for fundcheck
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
        wsse#Username: p('workday.updateWdBpStepGeneric.525-2.username'),
        wsse#Password @("Type": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): p('secure::workday.updateWdBpStepGeneric.525-2.password')
      }
    }
  },
  env#Body: {
    wd#Approve_Business_Process_Request @(wd#version: "v44.0"): {
      wd#Event_Reference:  {
        wd#ID @("wd:type": "WID"): payload.eventWid
      },
      wd#Approve_Business_Process_Data: {
        wd#Comment: if(payload.gsmStatus == "0")("Fund check failed. " ++ payload.comment) else ("Fund check passed")
      }
    }
  }
}