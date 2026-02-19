UPDATE XXPRT_SUPPLIER_DET_ONE_OB_STG 
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F'