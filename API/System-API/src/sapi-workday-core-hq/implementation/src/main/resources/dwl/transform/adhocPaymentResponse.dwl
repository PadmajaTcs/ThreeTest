%dw 2.0
/*
* INT 166 - Mapping file response Adhoc Payment
* 20240402 - Marius Paraschiv + Mapping the payload to JSON Output
* 20240410 - Marius Paraschiv + Eliminate message exceptions
*/
output application/json
import * from dw::core::Strings
import * from dw::core::Objects
ns env http://schemas.xmlsoap.org/soap/envelope/
ns wd urn:com.workday/bsvc
fun responsePayment(responsePaymentRef) = (
    do {
        fun namespaceToValueObj(nameValue) =  ({
            'input': nameValue mapObject ((value, key, index) -> {
                (value.@.'type') : value
            })
        }).'input'
        var adhocRef = responsePaymentRef.env#Envelope.env#Body.Submit_Ad_hoc_Payment_Response
        var adhocPayment = namespaceToValueObj(adhocRef.Ad_hoc_Payment_Reference)
    ---
    if (responsePaymentRef != null)
    {
        'submitAdhocPaymentResponse': {
            'adhocPaymentReference': {
                'wid': adhocPayment.WID,
                'adhocPaymentReferenceId': adhocPayment.Ad_hoc_Payment_Reference_ID,
                'paymentReferenceId': adhocPayment.Payment_Reference_ID
            }
        }
    }
    else
        null
})
---
[responsePayment(payload)]

