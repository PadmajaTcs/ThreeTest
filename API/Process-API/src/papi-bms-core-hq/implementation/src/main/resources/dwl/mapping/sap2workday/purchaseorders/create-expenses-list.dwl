%dw 2.0
import * from dw::core::Strings
output application/json
---
vars.expenses << {
	transactionAmount: vars.sapExpense.approvedAmount.value,
    project: payload.custom2.code,
    topTask: vars.wdTopTask.toptask,
    wpTask: vars.orgReferenceId,
    grant: payload.custom4.code,
    currency: vars.sapExpense.approvedAmount.currency,
    expenseType: vars.sapExpense.expenseType,
    exchangeRate: vars.sapExpense.exchangeRate.value,
    source: vars.sapExpense.source
}