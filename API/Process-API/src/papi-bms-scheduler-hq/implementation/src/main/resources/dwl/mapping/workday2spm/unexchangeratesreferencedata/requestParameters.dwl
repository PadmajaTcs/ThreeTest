%dw 2.0
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
---
{
	targetCurrencyID: ((payload.env#Envelope.env#Body.wd#Currency_List.*wd#Currency_Data filter ((currency, index) -> ("USD" splitBy ",") contains currency.wd#Currency_ID)).wd#WID) joinBy "!",
	sourceCurrencyID: payload.env#Envelope.env#Body.wd#Currency_List.*wd#Currency_Data.wd#WID joinBy "!",
	currencyRateType: if (vars.eventQueryParams.currencyRateType == "Average") "Average"
	                   else if (vars.eventQueryParams.currencyRateType == "Closing") "Closing"
                       else if (vars.eventQueryParams.currencyRateType == "Current") "Current"
                       else if (vars.eventQueryParams.currencyRateType == "Hedging") "Hedging"
                       else null
}