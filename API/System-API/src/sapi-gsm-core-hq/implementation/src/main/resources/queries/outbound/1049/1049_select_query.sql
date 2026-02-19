SELECT cvent_id
       ,vendor_id
       ,supplier_status
	   ,status_flag
  FROM xxtrl_participants_ob_stg
 WHERE batch_id = :batchId