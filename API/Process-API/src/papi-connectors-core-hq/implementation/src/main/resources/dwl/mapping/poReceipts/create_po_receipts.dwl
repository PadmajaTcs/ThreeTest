%dw 2.0
/*
 * 20250616 - snehith pabba -  initial file drafted for INT-1035
 * 20250630 - snehith pabba -  PO_TYPE attribute changes
 * 20250701 - snehith pabba -  RECEIPT_DATE, RUN_DATE attributes date format change 
 * 20250716 - snehith pabba -  RUN_DATE is changed to CET format
 */
output application/json
---
flatten(vars.fileContent.Report_Data.*Report_Entry map ((item) -> 
  (valuesOf(item filterObject ((value, key) -> key startsWith "RECEIPT_LINE")) map ((line) -> {
    "poType": item.PO_TYPE,
    "poNumber": item.PO_NUMBER,
    "receiptDate": item.DATE_OF_RECEIPT,
    "receiptNotes" : item.RECEIPT_NOTES,
    "createdBy": item.CREATED_BY,
    "receiptNumber": item.RECEIPT_NUM,
    "itemCode": line.ITEM_CODE,
    "temporaryLocation": line.TEMPORARY_LOCATION,
    "poLineRefId": line.PO_LINE_ID,
    "receiptQty": line.RECEIPT_QTY as Number,
    "receiptUom": line.RECEIPT_UOM,
    "paymentAmount": line.PAYMENT_AMOUNT as Number,
    "receiptComments": line.COMMENTS,
    "unitPrice": line.UNIT_PRICE as Number,
    "batchId": vars.batchId,
    "statusFlag": "N",
    "source": "Workday",
    "runDate": (now() >> "CET") as String {format:"dd-MM-YYYY HH:mm:ss"}
  }))
))