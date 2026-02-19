SELECT
    a.batch_id,
    a.receipt_number,
    a.status_flag,
    rtrim(XMLAGG(xmlelement(e, 'RECEIPT_NUMBER : '
                               || a.receipt_number
                               || ' - '
                               || 'PO_LINE_REF_ID : '
                               || nvl(a.po_line_ref_id, NULL)
                               || ' - ', b.error_message, '; ').extract('//text()')
        ORDER BY
            b.receipt_number
    ).getclobval(),
          '; ') error_message
FROM
    xxwho_po_receipt_inbound_stg a,
    xxwho_po_receipt_inbound_err b,
    APPLSYS.fnd_concurrent_requests c
WHERE
        a.batch_id = b.batch_id (+)
    AND a.batch_id = :batchId
    AND c.request_id = a.request_id
    AND c.phase_code = 'C'
GROUP BY
    a.batch_id,
    a.receipt_number,
    a.status_flag,
    b.receipt_number