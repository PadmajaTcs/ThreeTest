%dw 2.0
/*
 * 20250605 - abhishek sonavane - mapping as per gsm staging table format
 * 20250819 - abhishek sonavane - removed dates module 
 */
output application/java
---
payload map(item,ind) ->{
  "batch_id": item.batchId,
  "project_num": item.projectNum,
  "task_num": item.taskNum,
  "award_num": item.awardNum,
  "transaction_reference": item.transactionReference,
  "transaction_cost": item.transactionCost as Number,
  "exchange_rate_date": item.exchangeRateDate,
  "currency_code": item.currencyCode,
  "expenditure_type": item.expenditureType,
  "expenditure_org": item.expenditureOrg,
  "expenditure_item_date": item.expenditureItemDate ,
  "transaction_start_date": item.transactionStartDate ,
  "transaction_end_date": item.transactionEndDate,
  "source_module": item.sourceModule,
  "fund_check_flag": item.fundsCheck,
  "encumbrance_flag": item.encumbrance,
  "reversal_flag": item.reversalFlag
}