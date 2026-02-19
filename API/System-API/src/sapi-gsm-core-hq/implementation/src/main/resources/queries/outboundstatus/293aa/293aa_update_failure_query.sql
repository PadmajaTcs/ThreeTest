UPDATE XXTRL_PAYMENT_METHOD_OB_STG 
   SET status_flag = 'F',
       error_message = :errorMsg  
 WHERE batch_id = :batchId
   AND pi_key = :piKey