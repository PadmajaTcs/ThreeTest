%dw 2.0
/*
* INT 329 - Create order invoice request 
* 20240808 - Marius Paraschiv + Add new requirments to mapping
* 20240815 - Marius Paraschiv + Update field in conformity with requirement
* 20240820 - Marius Paraschiv + Add a new condition based on requirement
*/
output application/json skipNullOn="everywhere"
import * from dw::util::Coercions
fun updatePurchase(orderRef, connectId, cashInfo, transpDet, CustomAd) = (
    do {
        fun requestVal(value) = if (!(['Electonic Bank Transfer default', 'Electonic Bank Transfer secondary', ''] contains value.custom11.code))
            { paymentTypeId: value.custom11.code }
        else
            { paymentTypeId: null }
        var orderSupl = orderRef.lines map ((user) -> user update {
        case extendedAmount at .extendedAmount! -> if(cashInfo == [])
            toString(user.extendedAmount)
        else if (cashInfo != [] and transpDet != null)
            toString(user.extendedAmount / (orderRef.controlAmountTotal) * transpDet.amountRequested.value)
        else if (cashInfo != [] and transpDet == null)
            toString(user.extendedAmount)
        else null })     
    ---
    if (orderRef != null)
        data: requestVal(CustomAd) ++ (orderRef - 'lines' ++ lines: orderSupl) ++ { supplierConnectionId: connectId }
    else
        null
})
---
(updatePurchase(vars.responsePo, vars.supconnectId, vars.advanceRes, vars.detailsRes, vars.travelRes).data update {
    case .controlAmountTotal -> updatePurchase(vars.responsePo, vars.supconnectId, vars.advanceRes, vars.detailsRes, vars.travelRes).data.lines.*extendedAmount reduce ($$ + $)
})  - 'orderNumber'