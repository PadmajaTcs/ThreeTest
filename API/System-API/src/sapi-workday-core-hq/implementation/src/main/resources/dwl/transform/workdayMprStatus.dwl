%dw 2.0
/*
* INT 285 - Mapping file
* 20240322 - Marius Paraschiv + Mapping the payload to JSON Output
* 20241108 - Marius Paraschiv + Update mapping for pay and amount fields
*/
output application/json
import * from dw::core::Strings
import * from dw::core::Objects
ns wd urn:com.workday/bsvc

fun xmlToJsonMiscStatus(miscStatusRef) = ( do {
    fun namespaceToValueObj(nameValue) =  ({
        'input': nameValue mapObject ((value, key, index) -> {
            (value.@.'type') : value
        })
    }).'input'
    fun updateKeyObj(keyObjRef) = keyObjRef mapObject ((value, key, index) -> {
        (lower(key)): value
    })
    fun requestDet(nrReq) = (nrReq as Number) default null 
    ---
    if (miscStatusRef != null) {
        reportEntry: miscStatusRef.wd#Report_Data.*wd#Report_Entry default [] map  (itemRef, indexRef) ->  {
            miscellaneousPaymentRequest: updateKeyObj(namespaceToValueObj(itemRef.Miscellaneous_Payment_Request) - 'WID'),
            requestNumber: itemRef.Request_Number,
            referenceId: itemRef.referenceID,
            company: updateKeyObj(namespaceToValueObj(itemRef.'Company') - 'WID' - 'Organization_Reference_ID'),
            payee: updateKeyObj(namespaceToValueObj(itemRef.'Payee') - 'WID'),
            documentDate: itemRef.Document_Date,
            documentStatus: updateKeyObj(namespaceToValueObj(itemRef.'Document_Status') - 'WID'),
            paymentStatus: updateKeyObj(namespaceToValueObj(itemRef.'Payment_Status') - 'WID'),
            requestExpressPay: if (['0', '1'] contains itemRef.Request_Express_Pay)
                requestDet(itemRef.Request_Express_Pay)
            else null,
            externalReference: itemRef.External_Reference,
            memo: itemRef.Memo,
            amount: requestDet(itemRef.Amount),
            currency: updateKeyObj(namespaceToValueObj(itemRef.'Currency') - 'WID' - 'Currency_Numeric_Code'),
            miscellaneousPaymentRequestEventGroup: {
                'lastFunctionallyUpdated': itemRef.Miscellaneous_Payment_Request_Event_group.Last_Functionally_Updated
            }
        }
    }
    else
        null
})
fun mappingObject(data) =  if((data is Object) == false) data else
data mapObject ((value, key, index) -> 
    value match {
        case value is Object -> (camelize(key)) :  mappingObject(value)
        case value is Array -> (camelize(key)) : value map (mappingObject($))
        else -> (camelize(key)) : value
    }
)

---
mappingObject(xmlToJsonMiscStatus(payload)).reportEntry

