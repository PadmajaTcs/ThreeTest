SELECT approval_type
       ,vendor_id
       ,project_code
       ,approval_limit
       ,approval_level
       ,status_flag
       ,cost_center
  FROM xxtrl_project_approvers_ob_stg
 WHERE batch_id = :batchId