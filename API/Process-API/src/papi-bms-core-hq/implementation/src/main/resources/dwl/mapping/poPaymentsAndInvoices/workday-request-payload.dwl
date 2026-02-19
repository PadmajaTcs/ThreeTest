%dw 2.0
/*
* 20250624 - shubham singh - inital file drafted for INT-1037
* 20250703 - shubham singh - Updated purchaseOrderLine Id to poLineRefId
* 20250716 - shubham singh - Updated InvoiceNumber,InvoiceStatus,InvoiceQuantity,InvoiceAmount,PaymentStatus and PaymentAmount
* 20250717 - shubham singh - Reverted changes done on 20250716
* 20250722 - shubham singh - Changes for purchaseOrderLineID mapping change
*/
var tempPayload = payload groupBy($.poLineId)
output application/json
---
tempPayload pluck ((value, key, index) -> 
    {
        "purchaseOrderLine" : {
            "id" : "Purchase_Order_Line_ID=" ++ value[0].poLineRefId default ""
        },
        "countryOfOrigin" : "Origin",
        "invoiceNumber" : (value.invoiceNum map ((item, index) -> item default "")) joinBy (","),
        "invoiceStatus" : (value.invoiceStatus map ((item, index) -> item default "")) joinBy (","),
        "invoiceQuantity" : (value.invoiceQuantity map ((item, index) -> item default "")) joinBy (","),
        "invoiceAmount" : (value.invoiceAmount map ((item, index) -> item default "")) joinBy (","),
        "paymentStatus" : (value.paymentStatusFlag map ((item, index) -> item default "")) joinBy (","),
        "paymentAmount" : (value.paymentAmount map ((item, index) -> item default "")) joinBy (",")
    }
)
