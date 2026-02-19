%dw 2.0
output application/json
---
payload.currencySets ++ (vars.outputPayload default [])