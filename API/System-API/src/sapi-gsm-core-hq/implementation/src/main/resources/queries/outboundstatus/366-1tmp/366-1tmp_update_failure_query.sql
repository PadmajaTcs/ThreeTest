UPDATE XXHR_GENERIC_POSITION_STG
SET
    status_flag = 'F',
    error_message = :errorMessage
WHERE
        batch_id = :batchId
    AND POSITION_NUMBER = :externalId
