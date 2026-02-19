%dw 2.0
/*
 * 20250630 - Thanees Ahmed -  PEXV2 PO Creation Process input params for bulk insert table - Expenses
 */
output application/json
---
payload map {
  "batch_id": $.travelRequestId,
  "cost_type_line_number": $.costTypeLineNumber,
  "cost_type": $.costType,
  "cost_type_currency": $.costTypeCurrency,
  "cost_transaction_date": $.costTransactionDate,
  "cost_type_amount": $.costTypeAmount,
  "reimbursement_currency": $.reimbursementCurrency,
  "reimbursement_amount": $.reimbursementAmount,
  "undss_from_country": $.undssFromCountry,
  "undss_from_city": $.undssFromCity,
  "undss_to_country": $.undssToCountry,
  "undss_to_city": $.undssToCity,
  "travel_mode": $.travelMode,
  "pta_line_number": $.ptaLineNumber,
  "project_num": $.projectNumber, 
  "task_number": $.taskNumber,
  "award_number": $.awardNumber,
  "pta_amount": $.ptaAmount,
  "pta_currency": $.ptaCurrency,
  "pta_approved_amount": $.ptaApprovedAmount,
  "pta_approved_currency": $.ptaApprovedCurrency,
  "pta_percentage": $.ptaPercentage,
  "created_on": $.createdOn
}