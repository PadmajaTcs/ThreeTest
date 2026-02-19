UPDATE XXWHO_CEM_AWARD_FUNDSAVBL_STG                                                                                                                     SET STATUS_FLAG = 'P'
WHERE BATCH_ID = :batchId
AND AWARD_ID = :awardId