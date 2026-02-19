%dw 2.0
/*
 * 20250708 - purbayan saha - initial file drafted for int1033
 * 20250716 - purbayan saha - updated null check condition
 * 20250806 - purbayan saha - updated field mapping
 * 20250808 - soumallya dutta - updated field mapping
 * 20250813 - purbayan saha - updated field mapping
 */
output application/json
var header = vars.workdayPayload.Report_Data.Report_Entry
var line = vars.workdayPayload.Report_Data.Report_Entry.*Purchase_Order_Line
---
line map {
    "PO_LINE_NUM": $.Line_Number,
    "RECEIPT_TOLERANCE": header.Receipt_Tolerance,
    "ITEM_CODE": $.Purchase_Item_Code,
    "ITEM_DESCRIPTION": $.Item_Description,
    "LINE_TYPE": $.PO_Line_Type,
    "QUANTITY": $.Quantity default null,
    "UNIT_OF_MEASURE": $.Unit_Of_Measure default null,
    "CURRENCY_UNIT_PRICE": $.Unit_Cost default null,
    "CURRENCY_AMOUNT": $.Extended_Amount default null,
    "NEED_BY_DATE": $.Requested_Delivery_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
    "CATEGORY_NAME": $.Category_ID,
    "RECEIPT_REQUIRED_FLAG": $.Receipt_Required,
    "CREATION_DATE": vars.creationDate,
    "CREATED_BY": header.Created_By,
    "LAST_UPDATED_BY": header.Last_Updated_By,
    "REQ_NUMBER": $.Requisition_Number,
    "PR_LINE_REF_ID": $.Requisition_Line_Reference_ID,
    "PO_LINE_REF_ID": $.PO_Line_Reference_ID,
    "SENDING_STOCK_OWNER": $.Sending_Stock_Owner,
    "SHIPPING_WEIGHT": $.Shipping_Weight,
    "COUNTRY_OF_ORIGIN": $.Country_Of_Origin,
    "KEEP_COOL": $.Commodity_Code,
    "COMMODITY_CODE": $.Spend_Category,
    "CANCEL_DATE": header.Canceled_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
    "RECEIVING_STATUS": $.Receiving_Status,
    "BP_EVENT_ID": header.Event_WID,
    "PO_NUMBER": header.Document_Number,
    "TRANSACTION_TYPE": $.GSM_Line_Action,
    "BATCH_ID": vars.batchId
}