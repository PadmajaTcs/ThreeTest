SELECT
    xfis.batch_id,
    xfis.invoice_num,
    xfis.invoice_line_no,
    xfis.status_flag,
    	rtrim(XMLAGG(xmlelement(e, xfie.error_message, '; ').extract('//text()')
        ORDER BY
           xfis.invoice_num
    ).getclobval(),
          '; ') error_message
FROM
    xxprt_freight_invoice_ib_stg    xfis,
    xxprt_freight_invoice_err_tbl   xfie,
    applsys.fnd_concurrent_requests fcr
WHERE
        xfis.batch_id = xfie.batch_id (+)
    AND xfis.batch_id = :batchId
    AND fcr.request_id = xfis.request_id
    AND fcr.phase_code = 'C'
GROUP BY
    xfis.batch_id,
    xfis.invoice_num,
    xfis.invoice_line_no,
    xfis.status_flag