%dw 2.0
output application/json
/*
 * 20240112 - jerome carton - added the effectiveTimestamp value
 */
---
payload.Report_Data.*Report_Entry default [] map (value, index) ->
{
	"from_currency": value.from_currency,
	"to_currency": value.to_currency,
	"conversion_date": value.conversion_date as DateTime as Date {format: "yyyy/MM/dd"},
	"conversion_type": value.conversion_type,
	"un_currency_code": value.un_currency_code,
	"conversion_rate": value.conversion_rate,
	"inv_conversion_rate": value.inv_conversion_rate,
	"effectiveTimestamp": vars.setParams.effectiveTimestamp
}