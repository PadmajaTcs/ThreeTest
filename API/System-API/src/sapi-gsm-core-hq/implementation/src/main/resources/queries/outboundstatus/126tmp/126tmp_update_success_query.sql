UPDATE XXHR_SPM_EMPLOYEE_STG
   SET status_flag = 'P'
 WHERE batch_id = :batchId
AND PERSON_ID = :externalId
