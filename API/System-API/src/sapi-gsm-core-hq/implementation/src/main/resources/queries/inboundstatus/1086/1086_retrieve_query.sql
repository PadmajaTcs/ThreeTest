SELECT
    a.batch_id,
    a.item_name,
    a.status_flag,
	rtrim(XMLAGG(xmlelement(e, b.error_message, '; ').extract('//text()')
        ORDER BY
            a.item_name
    ).getclobval(),
          '; ') error_message
FROM
    xxwho_item_master_inbound_stg a,
    xxwho_item_master_inbound_err b,
    APPLSYS.fnd_concurrent_requests c
WHERE
        a.batch_id = b.batch_id (+)
    AND a.batch_id = :batchId
    AND c.request_id = a.request_id
    AND c.phase_code = 'C'
GROUP BY
    a.batch_id,
    a.status_flag,
    a.item_name