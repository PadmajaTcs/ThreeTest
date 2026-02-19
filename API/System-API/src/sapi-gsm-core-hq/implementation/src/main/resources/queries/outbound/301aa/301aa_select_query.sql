SELECT xtris.batch_id
       ,xtris.concur_travel_request_num
       ,xtris.concatenated_po
       ,xtris.status_flag
       ,LISTAGG(xtre.error_message,',') error_message
  FROM xxtrl_travel_request_ib_stg   xtris
       ,xxtrl_travel_request_err_tbl xtre
 WHERE xtris.batch_id = xtre.batch_id(+)
   AND xtris.last_update_date > to_date(:lastRunDate, 'DD-MON-YYYY HH24:MI:SS')
   AND xtris.status_flag IS NOT NULL
 GROUP BY xtris.batch_id
          ,xtris.concur_travel_request_num
          ,xtris.concatenated_po
          ,xtris.status_flag