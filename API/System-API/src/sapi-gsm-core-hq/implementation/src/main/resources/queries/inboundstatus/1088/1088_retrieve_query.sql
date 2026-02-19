SELECT
    a.batch_id,
    a.location_name,
    a.status_flag,
    rtrim(XMLAGG(xmlelement(e, b.err_msg, '; ').extract('//text()')
        ORDER BY
            b.location_name
    ).getclobval(),
          '; ') error_message
FROM
    xxhr_loc_details_stg    a,
    xxhr_loc_details_err    b,
    APPLSYS.fnd_concurrent_requests c
WHERE
        a.batch_id = b.batch_id (+)
    AND a.batch_id = :batchId
    AND c.request_id = a.request_id
    AND c.phase_code = 'C'
GROUP BY
    a.batch_id,
    a.location_name,
    a.status_flag