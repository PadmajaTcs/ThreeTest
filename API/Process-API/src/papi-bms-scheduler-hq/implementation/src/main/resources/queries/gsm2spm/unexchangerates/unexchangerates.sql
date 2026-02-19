SELECT
   :xCorrelationId as X_CORRELATION_ID,
   FROM_CURRENCY,
   TO_CURRENCY,
   CONVERSION_DATE,
   Conversion_rate 
FROM
   apps.gl_daily_rates 
WHERE
   conversion_type = '1000' 
   and status_code = 'C' 
   and from_currency = 'USD' 
   and conversion_date >= sysdate 
ORDER BY
   CONVERSION_DATE
