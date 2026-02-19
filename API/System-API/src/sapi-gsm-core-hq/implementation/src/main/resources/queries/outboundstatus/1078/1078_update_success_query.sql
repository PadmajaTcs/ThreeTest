UPDATE  XXWHO_CEM_AWARD_CLOSURE_STG                                                                                                                          SET STATUS_FLAG = 'P'
WHERE BATCH_ID = :batchId
AND AWARD_ID = :awardId
AND STATUS_FLAG != 'F'