/*
* 2024-06-19 Aurelia Cadar updated mapping
*/
%dw 2.0
output application/json
import * from dw::core::Strings
var item = vars.upsertData map(value)->{
     "paymentTypeLabel": value.PaymentTypeLabel,
     "accountName": value.AccountName,
     "sourceId": value.ID
}
---

item map(value)->{
    "sourceId": value.accountName,
    "typeObject": p('syncPaymentTypes.typeObject'),
    "data": {
    "listId": p('syncPaymentTypes.listId'),
    "shortCode": value.accountName,
    "value": value.paymentTypeLabel
}
}