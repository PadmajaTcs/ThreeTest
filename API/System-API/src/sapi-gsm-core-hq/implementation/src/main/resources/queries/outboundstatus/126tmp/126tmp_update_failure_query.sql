UPDATE XXHR_SPM_EMPLOYEE_STG
  SET status_flag = 'F',
  error_message = :errorMessage
WHERE batch_id = :batchId
  AND PERSON_ID = :externalId
