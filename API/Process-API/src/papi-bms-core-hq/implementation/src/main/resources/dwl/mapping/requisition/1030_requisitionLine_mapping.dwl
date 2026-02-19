%dw 2.0
/*
 * 20250618 -soumallya dutta-  initial draft for INT-1030
 * 20250628 -soumallya dutta-  Updated for default values and date format INT-1030
 * 20250628 -soumallya dutta-  Updated mapping fields format INT-1030
 * 20250703 -soumallya dutta-  line type modified
 * 20250704 -soumallya dutta-  mapping update to remove RequisitionCategory 'SERVICES' from CATEGORY_NAME
 * 20250729 -soumallya dutta-  new Sequence PR_LINE_NUM logic updated
 * 20260123 -ankush goel- truncate note to buyer
 */
fun truncateStr(substr, oct) = 
	    if (substr == null)
            null
        else
            do {
			var maxBytes = oct
			var original = substr replace /(\r\n|\n)/ with ""
			var utf8Bytes = original as Binary { encoding: "UTF-8" }
	        ---
	        if (sizeOf(utf8Bytes) > maxBytes)
	            ((utf8Bytes[0 to maxBytes - 1]) as String {encoding: "UTF-8"}) replace "\uFFFD" with ""
	        else
	            original
	}
output application/json
var reqEntry = vars.originalPayload.Report_Data.Report_Entry
var RequisitionCategory = reqEntry.Requisition_Category
---
(vars.originalPayload.Report_Data.Report_Entry.*Requisition_Line) map ((line,index) -> {
    CATEGORY_NAME: line.Category_ID default null,
    SHIPPING_METHOD_REF: reqEntry.Shipping_Method_Reference_ID default null,
    NEED_BY_DATE: (line.Requested_Delivery_Date  as  Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
    CURRENCY_CODE:  reqEntry.Requisition_Currency default null ,
    BATCH_ID: reqEntry.Integration_Event_WID,
    BP_EVENT_ID: reqEntry.Event_WID,
    REQ_NUMBER: reqEntry.Requisition_Number ,
    CREATION_DATE: vars.creationDate,
    PFI_LINE_REF: line.PFI_Line_Reference default null,
    ITEM_DESCRIPTION:  line.Item_Description default null,
    NOTE_TO_BUYER: truncateStr(line.Memo,480),
    LINE_TYPE:  line.Requisition_Line_Type default null ,
    LINE_CURRENCY_AMOUNT:  line.Extended_Amount as Number default null,
    CURRENCY_UNIT_PRICE: line.Unit_Cost as Number default null,
    ITEM_CODE: line.Purchase_Item_Code default null,
    JUSTIFICATION:  line.Emergency_Event default null,
    PROJECT_ACCOUNTING_CONTEXT: "Y",
    LINE_QUANTITY:  line.Quantity as Number default null,
    REFERENCE_NUM: line.Unit_Reference default null,
    SUGGESTED_VENDOR_ID:  line.Supplier_Reference_ID as Number default null,
    SUGGESTED_VENDOR_SITE_ID:  line.Supplier_Connection_ID as Number default null,
	SUGGESTED_VENDOR_ITEM_NUM: null,
    UNIT_OF_MEASURE: line.Unit_Of_Measure default null,
    PR_LINE_REF_ID: line.Requisition_Line_Reference_ID  default null,
    PR_LINE_NUM:  (if (RequisitionCategory == "SERVICES") (line.Requisition_Line_Reference_ID splitBy "-")[-1] else line.Line_Order) as Number
 })