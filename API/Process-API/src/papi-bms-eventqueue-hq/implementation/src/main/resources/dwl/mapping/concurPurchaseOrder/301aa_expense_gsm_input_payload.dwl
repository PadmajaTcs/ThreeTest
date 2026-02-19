%dw 2.0
output application/json
/*
 * 20250625 - Thanees Ahmed -  initial draft for INT-301AA
 */
---
(vars.expenseDetails flatMap (parent) ->
  parent.allocations map (child) ->
    {
        "travelRequestId" : vars.travelRequestId,
        "costTypeLineNumber" : parent.id,
        "costType" : parent.expenseType.id,
        "costTypeCurrency" : parent.transactionAmount.currency,
        "costTransactionDate" : parent.transactionDate as DateTime as String {format: "dd-MMM-yyyy HH:mm:ss"},
        "costTypeAmount" : if (parent.expenseType.id == "01069") "0" else parent.transactionAmount.value,
        "reimbursementCurrency" : if (parent.expenseType.id == "01069") 0 else parent.approvedAmount.currency,
        "reimbursementAmount" : if (parent.expenseType.id == "01069") 0 else parent.approvedAmount.value,
        "undssFromCountry" : if (parent.expenseType.id == "01069")parent.custom1.code else null,
        "undssFromCity" : if (parent.expenseType.id == "01069")parent.custom2.code else null,
        "undssToCountry" : if (parent.expenseType.id == "01069")parent.custom3.code else null,
        "undssToCity" : if (parent.expenseType.id == "01069") parent.custom4.code else null,
        "travelMode" : parent.custom5.code,
        "ptaLineNumber" : child.allocationId,
        "projectNumber" : child.custom2.code,
        "taskNumber" : child.custom3.code,
        "awardNumber" : child.custom4.code,
        "ptaAmount" : child.allocationAmount.value,
        "ptaCurrency" : child.allocationAmount.currency,
        "ptaApprovedAmount" : child.approvedAmount.value,
        "ptaApprovedCurrency" : child.approvedAmount.currency,
        "ptaPercentage" : child.percentage,
        "createdOn": (now() >> "CET") as String {format: "dd-MMM-yyyy HH:mm:ss"}
    } 
    )