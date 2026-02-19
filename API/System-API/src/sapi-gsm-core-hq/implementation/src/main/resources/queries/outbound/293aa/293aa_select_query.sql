SELECT pi_key
       ,payment_method
       ,status
       ,status_flag
  FROM xxtrl_payment_method_ob_stg
 WHERE batch_id = :batchId