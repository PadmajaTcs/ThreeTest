%dw 2.0
output application/csv quoteValues=true,escape="",header=true,separator=","
ns wd urn:com.workday.report/INT91_Workday_Currency_Conversion_Rates_Outbound
---
payload.wd#Report_Data.*wd#Report_Entry map {
    from_currency: $.from_currency,
    to_currency: $.to_currency,
    conversion_date: $.conversion_date,
    conversion_type: $.conversion_type,
    un_currency_code: $.un_currency_code,
    conversion_rate: $.conversion_rate,
    inv_conversion_rate: $.inv_conversion_rate
}