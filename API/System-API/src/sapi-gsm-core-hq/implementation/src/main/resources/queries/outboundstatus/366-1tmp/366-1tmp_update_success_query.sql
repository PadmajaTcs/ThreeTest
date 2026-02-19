UPDATE XXHR_GENERIC_POSITION_STG
SET
    status_flag = 'P'
WHERE
        batch_id = :batchId
    AND POSITION_NUMBER = :externalId
