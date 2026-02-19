%dw 2.0
/*
* 20250706 -soumallya dutta-  initial draft for INT-1034
* 20250708 -soumallya dutta-  query is modified by GSM for INT-1034
* 20250711 -Jagath Vasarla-  query is modified by GSM for INT-1034
* 20250721 -shubham singh- query is modified by GSM for INT-1032
* 20251110 -ankush goel- updated query for task 123112
* 20260218 -sai vanukuru - update query for task 126791
* 20260219 -sai vanukuru - updated error code where clause
*/
output application/json
var inClause = (payload.batchId map ":arg$$" reduce ((item, accumulator) -> accumulator ++ ", " ++ item))
---
{  
     "inClause" : 
     (payload.batchId map ":arg$$" reduce ((item, accumulator) -> accumulator ++ ", " ++ item)),
    "inputParameters" : payload.batchId map {
"arg$$" : $
} reduce ((item, accumulator = {}) -> item ++ accumulator),
"query": "SELECT a.batch_id, a.bp_event_id, a.status_flag, a.po_number, 'PO_NUMBER : ' || b.po_number || ' ' || replace(rtrim(XMLAGG(xmlelement(e, b.po_number || ' ' || 'PO_LINE_REF_ID : ' || NVL(po_line_ref_id, 'N/A') || ' - ' || 'PO_DIST_REF_ID : ' || NVL(po_dist_ref_id, 'N/A') || ' - ' || b.error_message, '; ').extract('//text()')  ORDER BY b.po_number ).getclobval(),  '; '), b.po_number, NULL) AS error_message FROM xxwho_po_header_inbound_stg a, xxwho_po_int_inbound_err b, applsys.fnd_concurrent_requests c WHERE a.batch_id = b.batch_id (+) AND a.batch_id IN (" ++ inClause ++ ") AND a.request_id = c.request_id AND c.phase_code = 'C' AND NVL(b.error_code,'ABC') <> 'PRTPOERR18' GROUP BY a.batch_id, a.bp_event_id, a.status_flag, a.po_number, b.po_number"
}