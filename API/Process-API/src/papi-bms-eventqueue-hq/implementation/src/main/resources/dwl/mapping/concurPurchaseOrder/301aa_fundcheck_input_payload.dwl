%dw 2.0
output application/json
/*
 * 20250625 - Thanees Ahmed -  initial draft for INT-301AA
 */
---
(vars.expenseDetails flatMap (parent) ->
  parent.allocations map (child) ->
    {
        "transactionReference" : child.allocationId,
        "transactionCost" : child.approvedAmount.value,
        "currencyCode" : child.approvedAmount.currency,
        "projectNum" : child.custom2.code,
        "taskNum" : child.custom3.code,
        "awardNum" : child.custom4.code,
    } 
    ++ 
    {
        "expenditureType" : vars.expenditureType,
        "expenditureOrg" : vars.expenditureOrg,
        "expenditureItemDate" : vars.travelStartDate,
        "transactionStartDate" : vars.travelStartDate,
        "transactionEndDate" : vars.travelStartDate,
        "batchId" : ("TRL_REQ_" ++ vars.travelRequestId ++ "_" ++ now() as String {format: "ddMMyyyyHHmmss"}),
        "sourceModule" : "TRL",
        "fundsCheck" : "Y",
        "encumbrance" : "N",
        "reversalFlag" : "N",
        "exchangeRateDate" : (now() >> "CET") as String {format: "dd-MMM-yyyy"}
     })filter ($.transactionCost > 0)