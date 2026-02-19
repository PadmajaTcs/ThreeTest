%dw 2.0
/*
* INT 166 - Mapping file response Adhoc Bank Transaction
*/
output application/json
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
fun responsePayment(responsePaymentRef) = (
    do {
        fun namespaceToValueObj(nameValue) =  ({
            'input': nameValue mapObject ((value, key, index) -> {
                (value.@.'type') : value
            })
        }).'input'
        var adhocRef = responsePaymentRef.env#Envelope.env#Body.Submit_Ad_hoc_Bank_Transaction_Response
        var tranaction = namespaceToValueObj(adhocRef.Ad_hoc_Bank_Transaction_Reference)
    ---
    if (responsePaymentRef != null)
    {
        'adhocBankTransactionReference': {
            'wid': tranaction.WID,
            'adhocBankTransactionId': tranaction.Ad_hoc_Bank_Transaction_ID
        }
    }
    else
        null
})
---
[responsePayment(payload)]

