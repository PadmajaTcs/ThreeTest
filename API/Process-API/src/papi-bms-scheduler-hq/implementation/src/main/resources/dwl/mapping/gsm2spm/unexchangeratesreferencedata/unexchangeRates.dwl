%dw 2.0
/*
* INT 90 - Mapping file Sync exchange rates
* 20250319 - Marius Paraschiv + Update the mapping of exchange rates for spm
*/
output application/java 
---
{   
      "IsoCode": payload.TO_CURRENCY,
      "ConversionRate": payload.CURRENCY_RATE,
      "StartDate": (payload.CONVERSION_START_DATE) as DateTime as Date {format: "yyyy-MM-dd"}
}