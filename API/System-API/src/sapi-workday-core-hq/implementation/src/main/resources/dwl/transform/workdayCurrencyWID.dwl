%dw 2.0
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
---
{
	targetCurrencyID: ((payload.env#Envelope.env#Body.wd#Currency_List.*wd#Currency_Data filter ((currency, index) -> (vars.setParams.targetCurrencies splitBy ",") contains currency.wd#Currency_ID)).wd#WID) joinBy "!",
	sourceCurrencyID: ((payload.env#Envelope.env#Body.wd#Currency_List.*wd#Currency_Data filter ((currency, index) -> (vars.setParams.sourceCurrencies splitBy ",") contains currency.wd#Currency_ID)).wd#WID) joinBy "!"
}