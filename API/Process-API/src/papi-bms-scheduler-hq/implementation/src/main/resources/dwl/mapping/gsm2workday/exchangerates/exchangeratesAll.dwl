%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250430 - Marius Paraschiv + Mapping the payload to json output
*/
output application/csv 
fun exchangeRates(rates) = ( do {
    fun exchange(entity: Any, rate: String) = {
        CalculateInverseRate: '1', CalculateCrossRates: '1',
        CrossRatesAnchorCurrency: 'USD', FromCurrency: entity.FROM_CURRENCY,
        EffectiveTimestamp: (entity.CONVERSION_START_DATE),
        TargetCurrency: entity.TO_CURRENCY, CurrencyRateType: rate,
        CurrencyRate: entity.CURRENCY_RATE
    }
    ---
    if (rates != null and typeOf(rates) ~= 'Array') {
        data: (rates map (convs, inx) -> exchange(convs, 'Current')) ++ (rates map (invs, ins) -> 
            exchange(invs, 'Average')) orderBy $.TargetCurrency
    } else null
})
---
exchangeRates(payload.UN_OPERATIONAL_RATES_DATASET.*UN_OPERATIONAL_RATES).data