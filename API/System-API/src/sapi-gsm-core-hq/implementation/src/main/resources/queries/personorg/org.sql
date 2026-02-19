SELECT 
   :xCorrelationId as X_CORRELATION_ID,
   bb.organization_id,
   bb.org_path,
   bb.name,
   bb.orghier1,
   bb.orghier2,
   bb.orghier3,
   bb.org_level,
   bb.organization_id_parent,
   bb.short_code,
   bb.org_type,
   bb.type_meaning,
   bb.region,
   bb.country_office,
   bb.country_code,
   bb.date_from,
   bb.date_to,
   bb.last_effective_date,
   TO_CHAR(bb.last_update_date, 'YYYY-MM-DD') last_update_date
   FROM
( SELECT DISTINCT
   aa.organization_id,
   Rtrim(aa.orghier1 || '/' || aa.orghier2 || '/' || aa.orghier3, '/') org_path,
   aa.name,
   aa.orghier1,
   aa.orghier2,
   aa.orghier3,
   aa.org_level,
   aa.organization_id_parent,
   aa.short_code,
   aa.org_type,
   aa.type_meaning,
   aa.region,
   aa.country_office,
   aa.country_code,
   aa.date_from,
   aa.date_to,
   aa.last_effective_date,
   aa.last_update_date
FROM
   (
      SELECT
         org.name name,
         Decode(Substr(org.attribute4, 1, 3), 'EM', 'WHO', 'EM_', 'WHO', 'EM/', 'WHO', 'AF', 'WHO', 'AF_', 'WHO', 'AF/', 'WHO', 'WP/', 'WHO', 'WP_', 'WHO', 'WP', 'WHO', 'SE', 'WHO', 'SE/', 'WHO', 'SE_', 'WHO', 'HQ', 'WHO', 'HQ/', 'WHO', 'EU/', 'WHO', 'EU', 'WHO', 'EU_', 'WHO', 'AM/', 'WHO', 'AM', 'WHO', 'AM_', 'WHO', 'WHO', 'WHO', 'TGF', 'TGF', 'FG', 'TGF', 'FG/', 'TGF', 'APC', 'APC', 'OU/', 'APC', 'OU/', 'APC', 'ICC', 'ICC', 'CC', 'ICC', 'CC/', 'ICC', 'SH', 'SHI', 'SH/', 'SHI', 'SHI', 'SHI', 'AI', 'AID', 'AID', 'AID', 'AI/', 'AID', 'UTD', 'UTD', 'UT/', 'UTD', 'UT', 'UTD') orghier1,
         Decode(LEVEL, 2, org.attribute4, 3, Substr(org.name, 1, 2), 4, Substr(org.name, 1, 2), 5, Substr(org.name, 1, 2), 6, Substr(org.name, 1, 2)) orghier2,
         Ltrim(Sys_connect_by_path(Substr(org.attribute4, 4, 6), '/'), '/') orghier3,
         LEVEL org_level,
         org.organization_id,
         org.date_from,
         org.date_to,
         pose.organization_id_parent,
         org.attribute3 budget_center_flag,
         org.attribute4 short_code,
         org.attribute7 last_effective_date,
         org.TYPE org_type,
         (
            SELECT
               meaning 
            FROM
               apps.hr_lookups 
            WHERE
               lookup_type = 'ORG_TYPE' 
               AND lookup_code = org.TYPE
         )
         type_meaning,
         Substr(org.name, 1, 2) region,
         (
            SELECT
               purf.row_low_range_or_name 
            FROM
               apps.pay_user_tables put,
               apps.pay_user_rows_f purf,
               apps.pay_user_columns puc,
               apps.pay_user_column_instances_f pucif 
            WHERE
               put.user_table_name LIKE 'XXWHO_HRM_COUNTRY_PARAMETERS' 
               AND purf.user_table_id = put.user_table_id 
               AND puc.user_table_id = put.user_table_id 
               AND puc.user_column_name = 'COUNTRY_CODE' 
               AND pucif.user_row_id = purf.user_row_id 
               AND pucif.user_column_id = puc.user_column_id 
               AND SYSDATE BETWEEN pucif.effective_start_date AND pucif.effective_end_date 
               AND SYSDATE BETWEEN purf.effective_start_date AND purf.effective_end_date 
               AND pucif.value = org.attribute6
         )
         country_office,
		 (
            SELECT
               pucif2.value
            FROM
               apps.pay_user_tables put,
               apps.pay_user_rows_f purf,
               apps.pay_user_columns puc,
               apps.pay_user_column_instances_f pucif,
               apps.pay_user_columns puc2,
               apps.pay_user_column_instances_f pucif2
            WHERE
               put.user_table_name LIKE 'XXWHO_HRM_COUNTRY_PARAMETERS' 
               AND purf.user_table_id = put.user_table_id 
               AND puc.user_table_id = put.user_table_id 
               AND puc.user_column_name = 'COUNTRY_CODE'
               AND puc2.user_table_id = put.user_table_id
               AND puc2.user_column_name = 'ISO_COUNTRY_CODE'
               AND pucif.user_row_id = purf.user_row_id 
               AND pucif.user_column_id = puc.user_column_id 
               AND pucif2.user_row_id = purf.user_row_id 
               AND pucif2.user_column_id = puc2.user_column_id
               AND SYSDATE BETWEEN pucif.effective_start_date AND pucif.effective_end_date 
               AND SYSDATE BETWEEN pucif2.effective_start_date AND pucif2.effective_end_date 
               AND SYSDATE BETWEEN purf.effective_start_date AND purf.effective_end_date 
               AND pucif.value = org.attribute6
         )
         country_code,
         org.last_update_date		 
      FROM
         apps.hr_all_organization_units org,
         apps.per_org_structure_elements pose 
      WHERE
         1 = 1 
         AND org.organization_id = pose.organization_id_child 
         AND pose.org_structure_version_id = 61 START WITH pose.organization_id_parent = 101 CONNECT BY PRIOR pose.organization_id_child = pose.organization_id_parent 
         AND PRIOR pose.org_structure_version_id = pose.org_structure_version_id ORDER SIBLINGS BY org.location_id,
         pose.organization_id_child
   )
   aa  CONNECT BY PRIOR aa.organization_id = aa.organization_id_parent) bb
   WHERE bb.org_level like NVL(:orgLevel,bb.org_level)
     AND bb.org_path like NVL(:orgPath,bb.org_path)
	 AND TO_CHAR(bb.last_update_date, 'YYYY-MM-DD') >= NVL(:lastUpdateDate,TO_CHAR(bb.last_update_date, 'YYYY-MM-DD'))