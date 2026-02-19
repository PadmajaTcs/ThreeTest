INSERT INTO XXTRL_TC_DELINQUENT_IB_STG
           (BATCH_ID, CONCUR_TC_NUM, CONCUR_TR_ID, SHOW_INDICATOR, CREATED_ON)
VALUES      (
  :batchId,
  :concurTcNum,
  :concurTrId,
  :showIndicator,
  to_date(:createdOn, 'DD-MON-YYYY HH24:MI:SS'))
