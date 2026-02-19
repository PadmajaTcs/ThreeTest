%dw 2.0
/*
* 20250717 - shubham singh - initial file drafted for INT-1037
* 20250721 - shubham singh - changes in mapping according to new mapping sheet
* 20250724 - shubham singh - payload changed to variable
*/
output application/json
fun renameKey(key: Key) = key match {
    case "invoiceNumber" -> "InvoiceNumber"
    case "invoiceStatus" -> "InvoiceStatus"
    case "invoiceQuantity" -> "InvoiceQuantity3"
    case "invoiceAmount" -> "InvoiceAmount3"
    case "paymentStatus" -> "PaymentStatus"
    case "paymentAmount" -> "PaymentAmount3"
    else -> (key)
}
---
vars.orginalPayload map((item)-> item mapObject (value, key) -> {
    (renameKey(key)) : value
})