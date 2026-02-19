SELECT
   :xCorrelationId as X_CORRELATION_ID,
   purf.user_row_id,
   purf.effective_start_date,
   purf.effective_end_date,
   put.user_table_id,
   put.business_group_id,
   purf.row_low_range_or_name DUTY_STATION_NAME,
   (
      select
         value 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'DUTY_STATION_CODE' 
         and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
   )
   DUTY_STATION_CODE,
   (
      select
         value 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'COUNTRY' 
         and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
   )
   COUNTRY_NAME,
   (
      select
         value 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_COUNTRY_PARAMETERS' 
         AND user_column_name = 'ISO_COUNTRY_CODE' 
         and ROW_LOW_RANGE_OR_NAME in 
         (
            select
               value 
            from
               apps.xxhr_user_defined_table udt 
            WHERE
               udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
               AND udt.user_column_name = 'COUNTRY' 
               and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
         )
   )
   COUNTRY_CODE,
   (
      select
         value 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'REGION' 
         and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
   )
   REGION_NAME,
   (
      select
         SUBSTR(value, 0, 2) 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'REGION' 
         and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
   )
   REGION_CODE 
FROM
   apps.pay_user_tables put,
   apps.pay_user_rows_f purf 
WHERE
   put.user_table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
   AND purf.user_table_id = put.user_table_id 
   AND sysdate BETWEEN purf.effective_start_date AND purf.effective_end_date 
   AND EXISTS 
   (
      select
         1 
      from
         apps.xxhr_user_defined_table udt 
      WHERE
         udt.table_name = 'XXWHO_HRM_DUTY_STATION_PARAMETERS' 
         AND udt.user_column_name = 'COUNTRY' 
         and ROW_LOW_RANGE_OR_NAME = purf.row_low_range_or_name
   )
--  AND ROWNUM <= 1 -- TBD