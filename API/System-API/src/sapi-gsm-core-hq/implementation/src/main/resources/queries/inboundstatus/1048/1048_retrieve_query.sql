SELECT xpis.batch_id
       ,xpis.cvent_id
       ,xpe.vendor_id
      ,status_flag
	   ,LISTAGG(xpe.error_message,',') error_message
  FROM xxtrl_participants_ib_stg   xpis
       ,xxtrl_participants_err_tbl xpe
 WHERE xpis.batch_id = xpe.batch_id(+)
   AND xpis.batch_id  = :batchId
 GROUP BY xpis.batch_id
          ,xpis.cvent_id
         ,xpe.vendor_id
          ,status_flag