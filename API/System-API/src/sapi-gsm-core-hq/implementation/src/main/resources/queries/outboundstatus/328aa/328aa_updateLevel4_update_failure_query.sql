UPDATE XXTRL_PTA_DETAILS_OB_STG 
   SET update_status_flag = 'F',
       error_message = :errorMsg  
 WHERE batch_id = :batchId
   AND level4_parent_code = :level4ParentCode