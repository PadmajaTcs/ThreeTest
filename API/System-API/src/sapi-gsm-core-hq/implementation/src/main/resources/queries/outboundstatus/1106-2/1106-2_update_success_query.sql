UPDATE xxmulesoft.xxhr_bms_employee_cwk_stg
   SET status_flag = 'P'
 WHERE batch_id = :batchId
AND STAFF_NUMBER = :staffNumber
