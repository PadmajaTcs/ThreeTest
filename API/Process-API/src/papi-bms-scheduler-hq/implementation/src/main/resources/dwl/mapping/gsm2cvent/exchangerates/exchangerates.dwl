%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250310 - Marius Paraschiv + Add the mapping for exchange rates
* 20250912 - Marius Paraschiv + Update the mapping function exchange rates
*/
import * from dw::core::Arrays
import * from dw::core::Objects import * from dw::core::Periods
fun exchangeRatesStr(conversion, structDt, inxData) = ( do {
    fun pointRf(intsRf) = {
        pathParams: { currency: intsRf.currency },
        dataRecord: {
            conversionRate: intsRf.conversionRate,
            startDate: intsRf.startDate, endDate: null
    }}
    fun trnsPts(trsRf, insOfs) = {
        pathParams: { currency: trsRf[insOfs].currency[insOfs], conversionRateId: trsRf[insOfs].id[insOfs] },
        dataRecord: {
            id: trsRf[insOfs].id[insOfs], conversionRate: trsRf[insOfs].conversionRate[insOfs],
            startDate: trsRf[insOfs].startDate[insOfs],  endDate: trsRf[insOfs].endDate[insOfs]
    }}
    var selects = conversion map ((start, irs) -> start filterObject ((rts, kns, its) -> start[kns] == [])) 
        filter ((files) -> sizeOf(files) > 0)
    var newCheck = selects map ((dots, ints) -> dots mapObject ((pof, tys, mns) -> 'rates': (tys)))
    var codes = ['USD', 'CAD', 'AUD', 'EUR', 'GBP', 'HKD', 'NZD', 'AED', 'NOK', 'INR', 'MXN', 'SEK', 'DKK', 'MYR', 
    'JPY', 'SGD', 'THB', 'IDR', 'KRW', 'CNY', 'TWD', 'RUB', 'CHF', 'CZK', 'HUF', 'QAR', 'ZAR', 'RON', 'HRK', 'TRY', 
    'BRL', 'PHP', 'SAR', 'PLN', 'ARS', 'AWG', 'AZN', 'BSD', 'BBD', 'BMD', 'CLP', 'COP', 'CRC', 'DOP', 'XCD', 'ILS', 
    'JMD', 'LVL', 'LTL', 'MDL', 'ANG', 'OMR', 'TTD', 'UAH', 'UYU', 'RSD', 'AFN', 'AMD', 'AOA', 'BAM', 'BDT', 'BGN', 
    'BHD', 'BOB', 'DZD', 'EEK', 'EGP', 'FJD', 'GTQ', 'HNL', 'ISK', 'JOD', 'KYD', 'KZT', 'LBP', 'MAD', 'NGN', 'NIO', 
    'ESP', 'FRF', 'PAB', 'PEN', 'PKR', 'PYG', 'SVC', 'SYP', 'VEF', 'VND', 'XPF', 'GYD', 'MOP', 'PGK', 'XOF', 'XAF', 
    'BZD', 'BYN', 'BWP', 'BND', 'BIF', 'KHR', 'CVE', 'KMF', 'CDF', 'DJF', 'ERN', 'FKP', 'GMD', 'GEL', 'GHS', 'GIP', 
    'GNF', 'HTG', 'KES', 'KWD', 'KGS', 'LAK', 'LRD', 'MKD', 'MGA', 'MWK', 'MVR', 'MRO', 'MUR', 'MNT', 'MZN', 'MMK', 
    'NAD', 'NPR', 'RWF', 'SHP', 'WST', 'STD', 'SLL', 'SBD', 'SOS', 'LKR', 'SRD', 'SZL', 'TOP', 'TND', 'UGX', 'UZS', 
    'VUV', 'YER', 'ZMW', 'ZWL', 'SCR', 'ETB', 'GHC', 'GWP', 'IQD', 'IRR', 'KPW', 'LSL', 'ROL', 'SDG', 'SKK', 'TJS', 
    'TMT', 'TZS', 'ALL', 'BTN', 'CUP', 'LD']  
    ---
    inxData match {
        case 'currency' -> conversion map {
            currency: $.TO_CURRENCY, startDate: $.CONVERSION_START_DATE as Date,
            endDate: $.CONVERSION_END_DATE as Date, conversionRate: $.CURRENCY_RATE
        } filter ((kns) -> codes contains kns.currency)
        case 'dates' -> { data: structDt map ((ofs, id) -> pointRf(ofs)),
            description: "Create Conversion Rates",
            url: "/currencies/{currency}/conversion-rates",
            operation: "POST"
        }
        case 'option' -> { data: leftJoin(conversion map ((exch, brt) -> exch filterObject ((conv, trf, funs) -> exch[trf] != [])) 
                filter ((base) -> sizeOf(base) > 0) map ((paths, cons) -> paths mapObject ((str, int, inx) -> trnsPts(paths, inx))), 
                structDt, (pas) -> pas.pathParams.currency, (pro) -> pro.currency) map (
                    ($.l) update { case refs at .dataRecord.endDate -> ($.r.startDate - days(1))
            }),
            description: "Create Conversion Rates",
            url: "/currencies/{currency}/conversion-rates/{conversionRateId}",
            operation: "PUT"
        }
        case 'rests' -> conversion zip structDt map ((adds, refs) -> {
            currencies: adds.pathParams.currency[0], status: adds.status[0],
            message: adds.data.message[0] default adds.message[0], failed: adds.failed[0], id: adds.job.id[0]
        })
        else -> []
}})
