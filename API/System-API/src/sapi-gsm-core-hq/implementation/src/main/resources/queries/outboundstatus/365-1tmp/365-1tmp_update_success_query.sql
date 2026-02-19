UPDATE xxhr_generic_org_stg
   SET status_flag = 'P'
 WHERE batch_id = :batchId
AND organization_id = :externalId
