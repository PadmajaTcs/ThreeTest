%dw 2.0
import * from dw::core::Strings
fun mapCompany(company) = (company first 2) match {
    case "AI" -> "CO-AI"
    case "UT" -> "CO-UT"
    case "RC" -> "CO-RC"
    case "CC" -> "CO-CC"
    else -> "CO-WHO"
}

fun groupByCPTG(data) = data groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant) pluck ((key, value, index) -> key) map {
    transactionAmount: ($.*transactionAmount reduce ((val, acc=0) -> acc + val)) as String {format: "0.00"},
    project: $[0].project,
    topTask: $[0].topTask,
    grant: $[0].grant,
    currency: "USD"
}
var wdExistingExpenses = groupByCPTG(flatten(vars.purchaseOrderDetails.Envelope.Body.Get_Purchase_Orders_Response.Response_Data.*Purchase_Order map (value) -> value.Purchase_Order_Data.*Service_Line_Data map (value1) -> {
    transactionAmount: value1.Extended_Amount,
    project: ((value1.*Worktags_Reference map $.*ID[?($.@"type" == "Project_ID")][0]) filter !isEmpty($))[0],
    topTask: ((value1.*Worktags_Reference map $.*ID[?($.@"type" == "Custom_Organization_Reference_ID")][0]) filter (!isEmpty($) and ($ first 2) == "TT"))[0],
    grant: ((value1.*Worktags_Reference map $.*ID[?($.@"type" == "Grant_ID")][0]) filter !isEmpty($))[0]
})) groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant)

var grouppedNewExpenses = groupByCPTG(vars.expenses) groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant)
output application/json
---
{
  "budgetdate": vars.travelRequestDetails.startDate,
  "company": mapCompany(vars.travelRequestDetails.custom1.code),
  "transactionStartDate": vars.travelRequestDetails.startDate,
  "transactionEndDate": vars.travelRequestDetails.endDate,
  "lines": (grouppedNewExpenses mapObject ((value, key, index) -> expenseObject: {
    transactionAmount: if(!isEmpty(wdExistingExpenses[key]) and value[0].transactionAmount > wdExistingExpenses[key][0].transactionAmount) (value[0].transactionAmount - wdExistingExpenses[key][0].transactionAmount) 
    else if (!isEmpty(wdExistingExpenses[key]) and value[0].transactionAmount < wdExistingExpenses[key][0].transactionAmount) null 
    else value[0].transactionAmount,
    project: value[0].project,
    topTask: value[0].topTask,
    grant: value[0].grant,
    currency: "USD"
})).*expenseObject filter $.transactionAmount != null
}
