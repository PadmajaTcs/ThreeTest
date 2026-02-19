SELECT
    COUNT(*) error_count
FROM
    xxwho_spm_proj_task_error
WHERE
    spm_proj_interface_id = :spm_proj_interface_id