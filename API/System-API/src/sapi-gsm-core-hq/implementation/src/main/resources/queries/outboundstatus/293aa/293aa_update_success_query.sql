UPDATE XXTRL_PAYMENT_METHOD_OB_STG 
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F'