UPDATE XXTRL_NOSTAFF_DETAILS_OB_STG 
   SET status_flag = 'F'
 WHERE batch_id = :batchId
   AND vendor_id = :vendorId