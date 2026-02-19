SELECT
    (
        SELECT
            value
        FROM
            apps.xxhr_user_defined_table
        WHERE
            user_column_name = 'DUTY_STATION_CODE'
            AND upper(TRIM(row_low_range_or_name)) = upper(TRIM(puc.user_column_name))
    ) duty_station_code,
   :xCorrelationId as X_CORRELATION_ID,
    puc.user_column_name        duty_station_name,
    decode(put.user_table_name, 'XXWHO_PAY_TEMP_TERM_STD_COST', 'Temporary', 'Longer Term') position_type,
    pur.row_low_range_or_name   grade,
    puci.value                  standard_cost,
    puci.effective_start_date,
    puci.effective_end_date,
    puci.user_column_instance_id
FROM
    apps.pay_user_tables               put,
    apps.pay_user_rows_f               pur,
    apps.pay_user_columns              puc,
    apps.pay_user_column_instances_f   puci
WHERE
    upper(TRIM(put.user_table_name)) IN (
        'XXWHO_PAY_LONG_TERM_STD_COST',
        'XXWHO_PAY_TEMP_TERM_STD_COST'
    )
    AND put.business_group_id = 101
    AND sysdate BETWEEN pur.effective_start_date AND pur.effective_end_date
    AND pur.user_table_id = put.user_table_id
    AND puc.user_table_id = put.user_table_id
    AND sysdate BETWEEN puci.effective_start_date AND puci.effective_end_date
    AND puci.user_row_id = pur.user_row_id
    AND puci.user_column_id = puc.user_column_id
--  AND ROWNUM <= 1 -- TBD