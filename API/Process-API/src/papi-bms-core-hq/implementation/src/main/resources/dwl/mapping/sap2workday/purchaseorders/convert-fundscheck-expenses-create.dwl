%dw 2.0
import * from dw::core::Strings
fun mapCompany(company) = (company first 2) match {
    case "AI" -> "CO-AI"
    case "UT" -> "CO-UT"
    case "RC" -> "CO-RC"
    case "CC" -> "CO-CC"
    else -> "CO-WHO"
}
output application/json
---
{
  "budgetdate": vars.travelRequestDetails.startDate,
  "company": mapCompany(vars.travelRequestDetails.custom1.code),
  "transactionStartDate": vars.travelRequestDetails.startDate,
  "transactionEndDate": vars.travelRequestDetails.endDate,
  "lines": vars.expenses groupBy ($.project ++ '_' ++ $.topTask ++ "_" ++ $.grant) pluck ((key, value, index) -> key) map {
	    transactionAmount: ($.*transactionAmount reduce ((val, acc=0) -> acc + val)) as String {format: "0.00"},
	    project: $[0].project,
	    topTask: $[0].topTask,
	    grant: $[0].grant,
	    currency: "USD"
	}
}
