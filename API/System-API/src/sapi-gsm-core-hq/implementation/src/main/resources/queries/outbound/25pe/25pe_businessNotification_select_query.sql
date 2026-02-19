SELECT 	a.project_number,
		a.task_number, 
		a.created_by_email,
		a.task_manager_person_email
    FROM 	apps.XXWHO_SPM_PROJ_TASK_POS_STG a
    where 	a.spm_proj_interface_id = :spm_proj_interface_id    		