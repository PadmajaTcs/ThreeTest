UPDATE xxhr_generic_org_stg
  SET status_flag = 'F',
  error_message = :errorMessage
WHERE batch_id = :batchId
  AND organization_id = :externalId
