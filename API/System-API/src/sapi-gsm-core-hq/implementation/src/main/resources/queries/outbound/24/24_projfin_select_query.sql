SELECT
    spm_proj_interface_id,
    spm_proj_fin_record_id spm_record_id,
    status_flag,
    project_party_id
FROM
    xxwho_spm_proj_fin_appr_stg
WHERE
    status_flag = 'P'
and project_role_type<> 'PROJECT MANAGER'
    AND spm_proj_interface_id = :spm_proj_interface_id
        