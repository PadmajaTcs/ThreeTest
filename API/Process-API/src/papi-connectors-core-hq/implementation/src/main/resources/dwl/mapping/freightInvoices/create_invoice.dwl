%dw 2.0
/*
* 20250723 - sunip bhattacharya -  initial file drafted for INT-1039
* 20250730 - abhishek sonavane - updated date formats 
* 20250818 - abhishek sonavane - updated Invoice Amount fields to Approved Amount from Original Amount
*/
output application/json
---
payload map {
    "INVOICE_NUM" : $."#InvoiceNumber" default null,
    "INVOICE_STATUS" : "Needs Approval",
    "SOURCE" : "Freight forwarder",
    "DESCRIPTION" : "Invoice against the movement " ++ $.MovementNo as String default null,
    "INVOICE_TYPE_LOOKUP_CODE" : $.InvoiceIdentifier default null,
    "INVOICE_DATE" : $.InvoiceDate as Date {format: "yyyy-MM-dd'T'HH:mm:ssZ"} as String {format: "dd-MMM-yyyy"} default null,
    "VENDOR_NUMBER" : $.VendorID default null,
    "VENDOR_SITE_CODE": $.VendorSiteID default null,
    "INVOICE_AMOUNT" : $.ApprovedAmount default null,
    "INVOICE_CURRENCY_CODE" : $.InvoiceCurrency default null,
    "DOC_CATEGORY_CODE" : "WHOHQ",
    "INVOICE_RECEIVED_DATE" : $.InvoiceSubmitDate as Date {format: "yyyy-MM-dd'T'HH:mm:ssZ"} as String {format: "dd-MMM-yyyy"} default null,
    "INVOICE_DESC" : "Supplier invoice without PO",
    "AMOUNT" : $.InvoiceLineApprovedAmount default null,
    "LINE_DESCRIPTION" : $.InvoiceLineType default null,
    "RELATED_INVOICE_NUM" : $.RelatedInvoiceNumber default null,
    "CREATED_ON" : (now() >> "CET") as String {format: "dd-MMM-YYYY HH:mm:ss"},
    "BATCH_ID" : vars.batchId,
    "INVOICE_LINE_NO" : $.InvoiceLineNumber default null,
    "STATUS_FLAG" : "N",
    "LAST_UPDATE_DATE": (now() >> "CET") as String {format: "dd-MMM-YYYY HH:mm:ss"}
}