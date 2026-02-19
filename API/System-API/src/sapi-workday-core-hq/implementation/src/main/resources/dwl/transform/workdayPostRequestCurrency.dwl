%dw 2.0
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wsse http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd
ns wd urn:com.workday/bsvc
output application/xml
---

{
env#Envelope @("xmlns:xsd": "http://www.w3.org/2001/XMLSchema", "xmlns:wsse": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"): 
{
"env:Header": {
wsse#Security @("env:mustUnderstand": "1"): {
"wsse:UsernameToken": {
"wsse:Username": p('workday.unexchangeRates.usernamePOST'),
"wsse:Password" @("Type": "http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText"): p('secure::workday.unexchangeRates.password')
        }
    }
},
"env:Body": {
    wd#Currency_GetAll @("wd:version":"v39.0") : {
    }


}

}

}