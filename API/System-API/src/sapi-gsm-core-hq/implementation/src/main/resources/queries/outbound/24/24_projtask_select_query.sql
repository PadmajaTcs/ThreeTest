SELECT
    spm_proj_interface_id,
    spm_task_record_id spm_record_id,
    status_flag,
    task_id,
    top_task_id,
    position_plan_line_id
FROM
    xxwho_spm_proj_task_pos_stg
WHERE
    status_flag = 'P'
    AND spm_proj_interface_id = :spm_proj_interface_id