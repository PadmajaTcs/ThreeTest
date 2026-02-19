SELECT
        spm_proj_interface_id,
        spm_proj_record_id,
        status_flag,
        project_id
    FROM
        xxwho_spm_proj_header_stg
    WHERE
        status_flag = 'P'
        AND spm_proj_interface_id = :spm_proj_interface_id