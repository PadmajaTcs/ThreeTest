SELECT
    spm_proj_interface_id,
    spm_fs_record_id spm_record_id,
    status_flag,
    fs_line_id
FROM
    xxwho_spm_proj_fund_sour_stg
WHERE
    status_flag = 'P'
    AND spm_proj_interface_id = :spm_proj_interface_id