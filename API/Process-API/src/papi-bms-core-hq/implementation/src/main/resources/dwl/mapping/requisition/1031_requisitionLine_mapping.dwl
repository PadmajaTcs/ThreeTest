    %dw 2.0
    /* 20250618 -soumallya dutta-  initial draft for INT-1031
    20250630 -soumallya dutta-  mapping fields update, date format change for INT-1031
    20240703- soumallya dutta-  mapping fields changes
    20240710- soumallya dutta-  Removed split mapping
    20240714- soumallya dutta-  Removed filtered as it was created to skip line fields to be null 
    20240715- soumallya dutta-  Added new fields as a part of mapping sheet
    20240730- soumallya dutta-  Added new fields CATEGORY_NAME as a part of logic change
    20240801- soumallya dutta-  Added new field logic CATEGORY_NAME as a part of logic change
    20260123 -ankush goel- truncate note to buyer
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
    var reqHeaders = vars.originalPayload.Request_Header.Sub_Headers.*Sub_Header
    output application/json  
    ---
    flatten(reqHeaders map ((reqHeader, index) -> reqHeader.Lines.*Line map ((line, index) -> {
        PFI_LINE_REF: line.Associated_PF_Line_Reference_ID,
        SHIPPING_METHOD_REF: line.Mode_Of_Shipment_Reference_ID default null,
        ITEM_DESCRIPTION: line.Item_Description default null,
        NOTE_TO_BUYER: truncateStr(vars.originalPayload.Request_Header.Internal_Memo,480),
        NEED_BY_DATE: (vars.originalPayload.Request_Header.Requested_Delivery_Date as Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
        CURRENCY_CODE: reqHeader.Requisition_Currency default null,
        LINE_TYPE: line.Requisition_Line_Type default null,
        CATEGORY_NAME: if ( line.Requisition_Line_Type == "Insurance" ) "Services.Services Categories.Cargo Insurance"
else if ( line.Requisition_Line_Type == "PF Line" ) "Services.Services Categories.Freight" 
else "",
        LINE_CURRENCY_AMOUNT: line.Total_Amount as Number default null,
        CURRENCY_UNIT_PRICE: line.Unit_Cost_Amount as Number default null,
        EXPENDITURE_ITEM_DATE : (line.Requested_Delivery_Date  as Date {format: "yyyy-MM-dd"}) as String {format: "dd-MMM-yyyy"} default null,
        ITEM_CODE: line.Purchase_Item_Identifier default null,
        JUSTIFICATION: vars.originalPayload.Request_Header.Emergency_Event_Name default null,     PROJECT_ACCOUNTING_CONTEXT: "Y",
        LINE_QUANTITY: line.Quantity as Number default null,
        REFERENCE_NUM: vars.originalPayload.Request_Header.Unit_Reference default null,
        SUGGESTED_VENDOR_ID: line.Supplier_Reference_ID  default null,
        SUGGESTED_VENDOR_ITEM_NUM: line.Supplier_Item_Identifier default null,
    SUGGESTED_VENDOR_SITE_ID: line.Supplier_Order_From_Connection_Reference_ID  default null,
        UNIT_OF_MEASURE: line.Unit_Of_Measure_Name default null,
        PR_LINE_NUM: line.Line_Seq_No as Number default null,
        PR_LINE_REF_ID: line.Line_Reference_ID default null,
        BATCH_ID: vars.originalPayload.Request_Header.Run_WID,
        BP_EVENT_ID: vars.originalPayload.Request_Header.Event_WID,
        REQ_NUMBER : reqHeader.Requisition_Number,
        CREATION_DATE: vars.creationDate
    })))
    filter ($ != null)