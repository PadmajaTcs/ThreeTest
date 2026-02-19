%dw 2.0
/*
 * 20250708 - purbayan saha - initial file drafted for int1033
 * 20250716 - purbayan saha - updated null check condition
 * 20250808 - soumallya dutta - updated field mapping
 * 20250813 - purbayan saha - updated mapping for revision number for bug #118099
 * 20251218 -ankush goel- truncate bill to and ship to location id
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
import * from dw::core::Strings
var header = vars.workdayPayload.Report_Data.Report_Entry
---
[{
    "VENDOR_ID": header.Supplier_Reference_ID,
    "BUYER_ID": header.Buyer_ID,
    "VENDOR_SITE_ID": header.Supplier_Connection_ID,
    "SHIP_TO_LOCATION_NAME": truncateStr(header.Shipping_Address_Location_Name,60),
    "BILL_TO_LOCATION_NAME": truncateStr(header.Bill_to_Address_Location_Name,60),
    "FOB": header.Shipping_Terms_ID,
    "CURRENCY_CODE": header.Currency,
    "RATE_DATE": header.Rate_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
    "ATTRIBUTE_CATEGORY": "STANDARD",
    "CREATION_DATE": vars.creationDate,
    "CREATED_BY": header.Created_By,
    "LAST_UPDATED_BY": header.Last_Updated_By,
    "APPROVAL_STATUS": "APPROVED",
    "PO_NUMBER": header.Document_Number,
    "PAY_ON_CODE": p('dwlLookup.payOnCode.' ++ (header.Procurement_Type)) default null,    "BP_EVENT_ID": header.Event_WID,
    "PROCUREMENT_TYPE": 
    	if (header.Purchase_Order_Category == "SERVICES") p('dwlLookup.procurementType.' ++ (header.Procurement_Type)) default null
    	else header.Procurement_Type,
    "FINAL_SHIPPING_WEIGHT": header.Gross_Weight,
    "NOTE_TO_BUYER": truncateStr(header.Internal_Memo,240),
    "FINAL_SHIPPING_VOLUME": header.Gross_Volume,
    "MODE_OF_SHIPMENT" : header.Shipping_Method,
    "EXPECTED_DELIVERY_DATE": header.Due_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
    "USED_BY": header.Purpose_Code,
    "PRE_ADVICE_EMAIL": header."Pre-advice_Email",
    "PRE_ADVICE_NAME": header."Pre-advice_Contact_Name",
    "PAYABLE_FROM": header.Shipping_Terms,
    "PAYABLE_UPTO": header.Carrier_Shipping_Terms,
    "SUPPLIER_CONTRACT_NUMBER": header.Supplier_Contract_Number,
    "DOWNPAYMENT_VALUE": header.Downpayment_Value,
    "PO_CANCEL_REASON": header.Cancelation_Reason,
    "TRANSACTION_TYPE": header.GSM_Action,
    "REVISION_NUM": header.Version,
    "PAYMENT_TERMS": header.Payment_Terms,
    "EMERGENCY_EVENT": header.Emergency_Event,
    "SOURCE": "Workday",
    "PO_TYPE": header.Purchase_Order_Category,
    "STATUS_FLAG": "N",
    "CANCEL_DATE": header.Canceled_Date as Date {format: "yyyy-MM-dd"} as String {format: "dd-MMM-yyyy"} default null,
    "BATCH_ID": vars.batchId
}]