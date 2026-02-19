SELECT 
	:xCorrelationId as X_CORRELATION_ID,
	conversion_date || 'T00:00:01-0000' "Effective Start Inclusive",
	conversion_date || 'T23:59:59-0000' "Effective End Exclusive",
	from_currency,
	to_currency,
	conversion_rate
FROM
	apps.gl_daily_rates gdr,
	apps.GL_DAILY_CONVERSION_TYPES gdt
WHERE
	gdr.conversion_type = gdt.conversion_type
	AND from_currency = 'USD'
	AND TRUNC (conversion_Date) = NVL(:dateincluded, TRUNC (SYSDATE+1))
	AND user_conversion_type = 'UN Rate'