SELECT 
	:xCorrelationId as X_CORRELATION_ID,
	(to_char(conversion_date,'yyyy-mm-dd') || 'T00:00:00+0200') effective_start_date,
	(to_char(conversion_date+1,'yyyy-mm-dd') || 'T00:00:00+0200') effective_end_date,
	from_currency,
	to_currency,
	conversion_rate
FROM
	apps.gl_daily_rates gdr,
	apps.GL_DAILY_CONVERSION_TYPES gdt
WHERE
	gdr.conversion_type = gdt.conversion_type
	AND to_currency = 'USD'
	AND TRUNC (conversion_Date) = NVL(:dateincluded, TRUNC (SYSDATE+1))
	AND user_conversion_type = 'UN Rate'