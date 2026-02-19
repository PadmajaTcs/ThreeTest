UPDATE XXTRL_DELINQUENT_DET_OB_STG
   SET status_flag = 'F'
 WHERE batch_id = :batchId
   AND VENDOR_ID = :vendorId