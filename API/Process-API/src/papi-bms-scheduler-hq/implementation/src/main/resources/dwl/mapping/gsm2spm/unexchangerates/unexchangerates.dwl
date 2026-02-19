%dw 2.0
output application/java
---
{
	"IsoCode": payload.TO_CURRENCY,
	"ConversionRate": payload.CONVERSION_RATE,
	"StartDate": payload.CONVERSION_DATE as Date
}