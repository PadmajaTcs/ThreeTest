%dw 2.0
/*
* 20250706 -soumallya dutta-  initial draft for INT-1032
* 20250708 -soumallya dutta-  query is modified by GSM for INT-1032
* 20250711 -Jagath Vasarla-  query is modified by GSM for INT-1032
* 20250721 -shubham singh- query is modified by GSM for INT-1032
* 20251110 -ankush goel- updated query for task 123112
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
"query": "SELECT a.batch_id, a.bp_event_id, a.status_flag, a.req_number, 'REQ_NUMBER : ' || b.req_number || ' ' || replace(rtrim(XMLAGG(xmlelement(e, b.req_number || ' ' || 'PR_LINE_REF_ID : ' || NVL(pr_line_ref_id, 'N/A') || ' - ' || 'PR_DIST_REF_ID : ' || NVL(pr_dist_ref_id, 'N/A') || ' - ' || b.error_message, '; ').extract('//text()')  ORDER BY b.req_number ).getclobval(),  '; '), b.req_number, NULL) AS error_message FROM xxwho_pr_header_inbound_stg a, xxwho_pr_int_inbound_err b, applsys.fnd_concurrent_requests c WHERE a.batch_id = b.batch_id (+) AND a.batch_id IN (" ++ inClause ++ ") AND a.request_id = c.request_id AND c.phase_code = 'C' GROUP BY a.batch_id, a.bp_event_id, a.status_flag, a.req_number,b.req_number"
}