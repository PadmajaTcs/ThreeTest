UPDATE XXTRL_PTA_DETAILS_OB_STG 
   SET update_status_flag = 'P', delete_status_flag = 'P'
 WHERE batch_id = :batch_id
   AND update_status_flag != 'F'
   AND delete_status_flag != 'F'