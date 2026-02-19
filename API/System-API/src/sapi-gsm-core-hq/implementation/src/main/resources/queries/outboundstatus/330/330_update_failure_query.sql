UPDATE XXWHO_TRL_ORG_HIERARCHY_STG
   SET STATUS_FLAG = 'F',
       ERROR_MESSAGE = :errorMsg
WHERE batch_id = :batchId
  AND ORG_CODE = :orgCode
