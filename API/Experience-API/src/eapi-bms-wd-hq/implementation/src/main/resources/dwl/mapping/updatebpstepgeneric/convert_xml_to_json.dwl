%dw 2.0
/*
 * 20250708 - abhishek sonavane - original version - convert application/xml to fundcheck request format application/json
 * 20250711- abhishek sonavane- changed mapping for exchangeRateDate field
 */
output application/json
---
payload.Report_Data.*Report_Entry map(value, index) -> {
  "expenditureType": "519-General Op. Costs",
  "expenditureOrg": value.Expenditure_Org,
  "expenditureItemDate": value.Budget_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "transactionStartDate": value.Budget_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "transactionEndDate": value.Budget_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "batchId": "WD_" ++ value.Integration_Event_ID,
  "sourceModule": "SUP",
  "fundsCheck": "Y",
  "encumbrance": "N",
  "reversalFlag": "N",
  "transactionCost": value.Extended_Amount as Number,
  "currencyCode": value.Funding_Amount_Currency,
  "projectNum": value.Project_ID,
  "taskNum": value.Task_Number,
  "awardNum": value.Grant_ID,
  "exchangeRateDate": value.Exchange_Rate_Date as  Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"},
  "transactionReference": value.Transaction_Reference ++ value.Project_ID ++ value.Task_Number ++ value.Grant_ID
}