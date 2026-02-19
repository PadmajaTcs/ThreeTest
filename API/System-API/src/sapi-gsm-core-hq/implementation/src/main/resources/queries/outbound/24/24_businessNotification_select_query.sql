SELECT 	a.project_number,
		a.created_by_email,
		b.role_approver_email
    FROM 	apps.XXWHO_SPM_PROJ_HEADER_STG a, 
    		apps.xxwho_spm_proj_fin_appr_stg b
    where 
    		a.spm_proj_interface_id = :spm_proj_interface_id and
    		a.spm_proj_interface_id=b.spm_proj_interface_id and 
    		b.project_role_type='PROJECT MANAGER'