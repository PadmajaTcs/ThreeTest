UPDATE XXTRL_EFT_PAY_METHOD_OB_STG 
   SET status_flag = 'F'
 WHERE batch_id = :batchId
   AND VENDOR_ID = :vendorId