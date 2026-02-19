%dw 2.0
/*
 * 20250728 - sai vanukuru - initial draft
 * 20250730 - sai vanukuru - created on set to CET timezone
 * 20250903 - sai vanukuru - allocationAmount logic changed
 */
output application/json
---
vars.financials.content.document.expenseEntry[0] flatMap ( $.allocation map(i,in) -> ({
    "batchId": vars.financials.content.document.report.reportId[0],
    "concurTrId": vars.financials.content.document.report.requestId
[0][0],
    "costTypeLineNum": $.entryId,
    "costPaymentType": $.reportEntryPaymentTypeCode,
    "costType": $.expenseTypeCode,
    "trExpenseId": $.requestEntryId,
    "costTypeFlag": $.entryIsPersonal,
    "transactionCurrency": $.entryCurrAlphaCode,
    "transactionAmount": $.reportEntryTransactionAmount,
    "reimbursableCurrecy": vars.financials.content.document.report.employeeCurrencyAlphaCode[0],
    "reimbursableAmount": $.entryApprovedAmount,
    "allocationId": i.allocationId,
    "projectNum": i.allocationCustom2Code,
    "taskNumber": i.allocationCustom3Code,
    "awardNumber": i.allocationCustom4Code,
    "allocationAmount": sum(i.journal.amountGross),
    "allocationPercent": i.allocationPercentage,
    "allocationCurrency": vars.financials.content.document.report.employeeCurrencyAlphaCode[0],
    "createdOn": (now() >> "CET") as Date { format : 'dd-MMM-yyyy'}
}))