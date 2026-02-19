UPDATE XXTRL_EMP_PARTICIPANTS_OB_STG 
   SET status_flag = 'F'
 WHERE batch_id = :batchId
   AND vendor_id = :vendorId