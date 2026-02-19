%dw 2.0
output application/json
/*
 * File: /sapi-gsm-core-hq/src/main/resources/dwl/transform/unexchangerates.dwl
 * Description:
 * 		This is the mapping from GSM to Generic Output of UN Exchange rates
 * 		GSM to Generic Output
 * Query: /sapi-gsm-core-hq/src/main/resources/queries/unexchangerates/unexchangerates-gsm-select.sql
 * 2023-04-03 Jerome Carton
 * 20250225 - Marius Paraschiv + Mapping the payload for output
 * 20250307 - Marius Paraschiv + Add mapping for tenant regarding the output
 * 20250325 - Marius Paraschiv + Update the output mapping with new fields based on new requirement
 */
fun exchangeStruct(exchange : Array, start : String, end: String, instance: String, strOfs, asOfRef) = ( do {
    var time = (end default now()) - (start  default now())
    ---
    if (exchange != null) {
        records: exchange..MAXRECORDS[0] default 0,
        tenant: instance,
        duration: time,
        page: strOfs.page as Number,
        pageSize: sizeOf(exchange),
        totalPages: if(!isEmpty(exchange..MAXRECORDS[0])) ceil((exchange..MAXRECORDS[0]) / strOfs.pageSize) else 0,
        asOf: asOfRef,
        data: exchange map {
            fromCurrency: $.FROM_CURRENCY, toCurrency: $.TO_CURRENCY,
            conversionRate: $.CURRENCY_RATE as String, conversionDate: $.CONVERSION_START_DATE,
            conversionType: $.CURRENCY_RATE_TYPE, unCurrencyCode: $.TO_CURRENCY,
            invConversionRate: (1 / $.CURRENCY_RATE) as String, effectiveTimestamp: $.CONVERSION_START_DATE
    }} 
    else null
})
---
exchangeStruct(payload, vars.calculateduration_startTime, vars.calculateduration_endTime, Mule::p('dbOracle.sid'), vars.eventQueryParams, vars.asoftimestampfile)


