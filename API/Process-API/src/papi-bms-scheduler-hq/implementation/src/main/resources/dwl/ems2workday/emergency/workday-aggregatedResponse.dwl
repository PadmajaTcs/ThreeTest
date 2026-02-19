%dw 2.0
output application/xml writeDeclaration=false 
ns ns0 urn:com.workday/bsvc 
---
Envelope:Body : ((vars.result.Envelope.Body default {} ++ payload.Envelope.Body default []))