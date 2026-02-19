%dw 2.0
output application/json
/*
 * 20250725 - abhishek sonavane - initial draft for freight invoice gsm input mapping
 */
---
payload map {
  "invoice_num": $.INVOICE_NUM,
  "invoice_status": $.INVOICE_STATUS,
  "source": $.SOURCE,
  "description": $.DESCRIPTION,
  "invoice_type_lookup_code": $.INVOICE_TYPE_LOOKUP_CODE,
  "invoice_date": $.INVOICE_DATE,
  "vendor_number": $.VENDOR_NUMBER,
  "vendor_site_code": $.VENDOR_SITE_CODE,
  "invoice_amount": $.INVOICE_AMOUNT,
  "invoice_currency_code": $.INVOICE_CURRENCY_CODE,
  "doc_category_code": $.DOC_CATEGORY_CODE,
  "invoice_received_date": $.INVOICE_RECEIVED_DATE,
  "invoice_desc": $.INVOICE_DESC,
  "invoice_line_no": $.INVOICE_LINE_NO,
  "amount": $.AMOUNT,
  "line_description": $.LINE_DESCRIPTION,
  "related_invoice_num": $.RELATED_INVOICE_NUM,
  "created_on": $.CREATED_ON,
  "batch_id": $.BATCH_ID,
  "status_flag": $.STATUS_FLAG,
  "last_update_date": $.LAST_UPDATE_DATE
}
