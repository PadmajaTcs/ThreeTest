%dw 2.0
import substringAfter from dw::core::Strings
output application/json
/*
* Transform the Aggregated Response
* 2024-03-04 + Srinu Kayakokula + Mapping the payload to Final Output
*/
var data =Mule::p('workday.supplierInvoices.path') splitBy('/')
var regex = "who[0-9]+"
var result = data filter (item) -> item matches regex
var defaultdate = now()
---
{
 tenant: (result default[])[0],
 duration: (  defaultdate - (vars.calculateduration_startTime default defaultdate)),
 data: payload
}