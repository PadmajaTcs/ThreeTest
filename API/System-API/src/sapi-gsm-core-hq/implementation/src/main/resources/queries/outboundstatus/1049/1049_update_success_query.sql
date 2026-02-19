UPDATE xxtrl_participants_ob_stg 
   SET status_flag = 'P'
 WHERE batch_id = :batchId
   AND status_flag != 'F'
   