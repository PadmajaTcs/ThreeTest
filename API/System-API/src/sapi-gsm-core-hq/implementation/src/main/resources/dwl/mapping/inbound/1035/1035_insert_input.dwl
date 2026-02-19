%dw 2.0
/*
 * 20250616 - snehith pabba -  initial file drafted for INT-1035
 */
output application/json
---
payload map ((item, index) -> 
{
    "poType": item.poType,
    "poNumber": item.poNumber,
    "receiptDate": item.receiptDate,
    "receiptNotes" : item.receiptNotes,
    "createdBy": item.createdBy,
    "receiptNumber": item.receiptNumber,
    "itemCode": item.itemCode,
    "temporaryLocation": item.temporaryLocation,
    "poLineRefId": item.poLineRefId,
    "receiptQty": item.receiptQty,
    "receiptUom": item.receiptUom,
    "paymentAmount": item.paymentAmount,
    "receiptComments": item.receiptComments,
    "unitPrice": item.unitPrice,
    "statusFlag": item.statusFlag,
    "source": item.source,
    "batchId": item.batchId,
    "runDate": item.runDate
})