UPDATE xxtrl_participants_ob_stg 
   SET status_flag = 'F'
 WHERE batch_id = :batchId
   AND cvent_id = :cventId