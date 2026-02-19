UPDATE XXWHO_CEM_AWARD_UPDATE_STG                                                                                                                          SET STATUS_FLAG = 'F',
ERROR_MESSAGE = :errorMsg
WHERE BATCH_ID = :batchId
AND AWARD_ID = :awardId