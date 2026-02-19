SELECT
    cem_interface_id,
    object_type,
    LISTAGG(error_message, ',') WITHIN GROUP(
            ORDER BY
                error_code
        ) AS ERROR_MESSAGE
FROM
	xxwho_cem_error
WHERE
	cem_interface_id = :batchId
GROUP BY
	cem_interface_id,
	object_type