%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250326 - Marius Paraschiv + Update the mapping fields and values
*/
output application/json
---
currency_sets: payload map {
    from_crn_code: $.FROM_CURRENCY,
    to_crn_code: $.TO_CURRENCY,
    start_date: $.CONVERSION_START_DATE as DateTime as Date {format: "yyyy-MM-dd"},
    rate: $.CURRENCY_RATE
}
