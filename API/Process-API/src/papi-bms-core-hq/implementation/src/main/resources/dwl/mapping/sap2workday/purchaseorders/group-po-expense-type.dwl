%dw 2.0
output application/json
fun mapExpenseType(expenseType) = expenseType match {
    case "Hotel paid by WHO" -> "Hotel PO"
    case "Airfare paid by WHO" -> "Transport PO"
    case "Rail paid by WHO" -> "Transport PO"
    else -> "Traveller PO"
}
---
(vars.expenses map ($ ++ {
    poType: mapExpenseType($.expenseType.name)
}) groupBy $.poType ) pluck ((key, value, index) -> key)