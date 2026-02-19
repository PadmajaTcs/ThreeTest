SELECT
    spm_proj_interface_id,
    spm_pc_record_id spm_record_id,
    status_flag,
    pc_line_id
FROM
    xxwho_spm_proj_plan_cost_stg
WHERE
    status_flag = 'P'
    AND spm_proj_interface_id = :spm_proj_interface_id