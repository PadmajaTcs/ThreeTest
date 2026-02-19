%dw 2.0
output application/json
/*
 * 20250728 - sai vanukuru - initial draft
 */
---
(vars.expensesPTA mapObject ((value, key, index) ->{
    (key): {
        "transactionCost": (value),
        "currencyCode": vars.currencyCode,
        "projectNum": ((key) splitBy "-") [0],
        "taskNum": ((key) splitBy "-") [1],
        "awardNum": ((key) splitBy "-") [2],
        "exchangeRateDate": (now() >> 'CET') as Date {format : 'dd-MMM-yyyy'},
        "transactionReference": (key) replace "-" with "",
        "expenditureType": vars.expenditureType,
        "expenditureOrg": vars.expenditureOrg,
        "expenditureItemDate": now() as Date {format : 'dd-MMM-yyyy'},
        "transactionStartDate": now() as Date {format : 'dd-MMM-yyyy'},
        "transactionEndDate": now() as Date {format : 'dd-MMM-yyyy'},
        "batchId": "TRLEXP" ++ "reportId" ++ now() as DateTime as String { format : 'ddMMyyyyHHmmss'},
        "sourceModule": "TRL",
        "fundsCheck": "Y",
        "encumbrance": "N",
        "reversalFlag": "N"
    }
} )) pluck ($)