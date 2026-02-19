INSERT INTO XXTRL_TC_COST_DETAIL_IB_STG
           (BATCH_ID, CONCUR_TR_ID, COST_TYPE_LINE_NUM, COST_PAYMENT_TYPE, COST_TYPE, TR_EXPENSE_ID, COST_TYPE_FLAG, TRANSACTION_CURRENCY, TRANSACTION_AMOUNT, REIMBURSABLE_CURRECY, REIMBURSABLE_AMOUNT, ALLOCATION_ID, PROJECT_NUM, TASK_NUMBER, AWARD_NUMBER, ALLOCATION_AMOUNT, ALLOCATION_PERCENT, ALLOCATION_CURRENCY, CREATED_ON)
VALUES      (
  :batchId,
  :concurTrId,
  :costTypeLineNum,
  :costPaymentType,
  :costType,
  :trExpenseId,
  :costTypeFlag,
  :transactionCurrency,
  :transactionAmount,
  :reimbursableCurrecy,
  :reimbursableAmount,
  :allocationId,
  :projectNum,
  :taskNumber,
  :awardNumber,
  :allocationAmount,
  :allocationPercent,
  :allocationCurrency,
  to_date(:createdOn, 'DD-MON-YYYY HH24:MI:SS'))
