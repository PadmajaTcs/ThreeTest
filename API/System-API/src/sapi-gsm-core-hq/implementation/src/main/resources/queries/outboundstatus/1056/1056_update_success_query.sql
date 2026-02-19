UPDATE XXTRL_DELINQUENT_DET_OB_STG 
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F'
   