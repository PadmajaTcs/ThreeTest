UPDATE XXTRL_EFT_PAY_METHOD_OB_STG
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F'
   AND NVL(FAILURE_FLAG,'N') <> 'Y'